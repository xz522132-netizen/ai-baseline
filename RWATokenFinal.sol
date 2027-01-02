// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/utils/Pausable.sol";
import "@openzeppelin/contracts/access/AccessControl.sol";
import "./IIdentityRegistry.sol";
import "./INAVOracle.sol";
import "./RedemptionQueue.sol";

contract RWATokenFinal is ERC20, Pausable, AccessControl {
    bytes32 public constant AGENT_ROLE = keccak256("AGENT_ROLE");
    bytes32 public constant PAUSER_ROLE = keccak256("PAUSER_ROLE");

    IIdentityRegistry public immutable registry;
    INAVOracle public immutable navOracle;
    RedemptionQueue public immutable redemptionQueue;

    uint256 public totalMinted;
    uint256 public totalBurned;

    event Minted(address indexed to, uint256 amount);
    event BurnedForRedeem(address indexed user, uint256 tokenAmount, uint256 valueClaim);
    event SupplyReconciled(uint256 totalSupply, uint256 minted, uint256 burned);

    constructor(
        address admin,
        address registryAddr,
        address navAddr,
        address queueAddr
    ) ERC20("RWA Final Token", "RWF") {
        require(admin != address(0), "zero admin");
        require(registryAddr != address(0), "zero registry");
        require(navAddr != address(0), "zero nav");
        require(queueAddr != address(0), "zero queue");

        registry = IIdentityRegistry(registryAddr);
        navOracle = INAVOracle(navAddr);
        redemptionQueue = RedemptionQueue(queueAddr);

        _grantRole(DEFAULT_ADMIN_ROLE, admin);
        _grantRole(AGENT_ROLE, admin);
        _grantRole(PAUSER_ROLE, admin);
    }

    // ========== 转账三道关 ==========
    function _update(address from, address to, uint256 amount)
        internal
        override
        whenNotPaused
    {
        if (from != address(0)) {
            require(registry.isVerified(from), "sender unverified");
        }
        if (to != address(0)) {
            require(registry.isVerified(to), "receiver unverified");
        }
        super._update(from, to, amount);
    }

    // ========== 发行业务 ==========
    function mint(address to, uint256 amount) external onlyRole(AGENT_ROLE) {
        require(to != address(0), "zero address");
        require(amount > 0, "amount zero");
        _mint(to, amount);
        totalMinted += amount;
        emit Minted(to, amount);
        _reconcileSupply();
    }

    // ========== 两段式赎回 ==========
    function requestRedeem(uint256 tokenAmount)
        external
        whenNotPaused
        returns (uint256 executableAt)
    {
        require(registry.isVerified(msg.sender), "sender unverified");
        require(balanceOf(msg.sender) >= tokenAmount, "insufficient");
        executableAt = redemptionQueue.requestRedeem(msg.sender, tokenAmount);
    }

    function executeRedeem() external whenNotPaused {
        (uint256 tokenAmount, uint256 valueClaim) = redemptionQueue.executeRedeem(msg.sender);
        _burn(msg.sender, tokenAmount);
        totalBurned += tokenAmount;
        emit BurnedForRedeem(msg.sender, tokenAmount, valueClaim);
        _reconcileSupply();
    }

    function cancelRedeem() external {
        redemptionQueue.cancelRedeem(msg.sender);
    }

    // ========== 应急工具箱 ==========
    function pause() external onlyRole(PAUSER_ROLE) {
        _pause(); // 内部已触发 Paused(msg.sender)
    }

    function unpause() external onlyRole(PAUSER_ROLE) {
        _unpause(); // 内部已触发 Unpaused(msg.sender)
    }

    function freezeIdentity(address account) external onlyRole(PAUSER_ROLE) {
        // 需提前将本合约地址加入 IdentityRegistry 的 FREEZER_ROLE
        registry.freezeIdentity(account);
    }

    // ========== 供应量对账 ==========
    function _reconcileSupply() internal {
        require(totalSupply() == totalMinted - totalBurned, "supply mismatch");
        emit SupplyReconciled(totalSupply(), totalMinted, totalBurned);
    }

    function reconcile() external view returns (bool) {
        return totalSupply() == totalMinted - totalBurned;
    }

    function pendingRedeemOf(address user)
        external
        view
        returns (RedemptionQueue.RedeemRequest memory)
    {
        return redemptionQueue.pendingRedeem(user);
    }
}
