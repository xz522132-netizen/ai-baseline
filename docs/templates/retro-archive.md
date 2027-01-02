# [RETRO-YYYYMMDD-NNN] 任务/周期复盘归档

> 归档建议：每完成一个 `P0 / P1` 任务、或发生过 `REJECTED_2_ESCALATED` 熔断、或每周五收尾时，按此模板归档至 `docs/archive/YYYY-MM/`。

## 1. 归档概览
- **关联任务 ID**：`TASK-20270101-001`（周复盘则列多个）
- **关联审批单**：`APPROVAL-20270102-001` / `N/A`
- **主责 / 协作分管**：`dev` / `ops`
- **审批级别**：`studio-l1-auto` | `studio-l2-review` | `studio-l3-approval`
- **最终状态**：`DONE` | `CANCELLED`
- **打回次数**：`0 / 2` | `1 / 2` | `2 / 2`
- **耗时对比**：预计 `X 小时` / 实际 `Y 小时`

## 2. 状态流转与熔断核对（参考）
```text
DRAFT ──(校验必填项通过)──> TRIAGED ──(分管接单)──> IN_PROGRESS
  │                                                      │
  └──(缺必填项)──> 打回补全                               ├──(studio-l1-auto 达标)────────> DONE
                                                         │
                                                         └──(studio-l2-review / studio-l3-approval 提审)──> REVIEW
                                                                             ├──(studio-l2-review 通过)─────────> DONE
                                                                             ├──(命中 studio-l3-approval 边界)──> PENDING_L3 ──(人工批准)──> DONE
                                                                             └──(不通过/打回)───────────────────> REJECTED_1
                                                                                                                    ├──(重做再提审)──> REVIEW
                                                                                                                    └──(第2次打回)──> REJECTED_2_ESCALATED
                                                                                                                                          └──(总控裁决)──> PENDING_L3 / CANCELLED / DONE
