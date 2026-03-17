Audience: Internal
Language: zh-CN
Last Updated: 2026-03-16
Owner: Shared
Source Data File: W1-01_risk_register.csv
Record Count: 10

# W1-01_risk_register（可读版）

## 字段列表
- risk_id
- risk
- impact
- trigger_condition
- mitigation
- owner
- severity
- probability
- status
- todo_flag

## 记录 001
- risk_id:
  R-001
- risk:
  仓库未初始化导致无权限边界与审计
- impact:
  协作不可控且无法追责
- trigger_condition:
  多人开始协作但仍用本地文件传递
- mitigation:
  远程仓库已建立并绑定origin
- owner:
  Shared
- severity:
  高
- probability:
  高
- status:
  Closed
- todo_flag:
  -

## 记录 002
- risk_id:
  R-002
- risk:
  管理员单点导致治理失效
- impact:
  管理员不可用时无法处理紧急权限与发布
- trigger_condition:
  唯一管理员离线超过4小时
- mitigation:
  设置备份管理员并完成最小化授权
- owner:
  Mia
- severity:
  高
- probability:
  中
- status:
  Open
- todo_flag:
  OPTIONAL_INFO_FROM_EMA

## 记录 003
- risk_id:
  R-003
- risk:
  分支保护缺失引发直接提交主干
- impact:
  未经审查代码进入生产
- trigger_condition:
  存在main直接push权限
- mitigation:
  启用main保护并禁止直接push
- owner:
  Mia
- severity:
  高
- probability:
  高
- status:
  In Progress
- todo_flag:
  OPTIONAL_INFO_FROM_EMA

## 记录 004
- risk_id:
  R-004
- risk:
  CI缺失导致低质量变更进入主干
- impact:
  回归缺陷与故障概率上升
- trigger_condition:
  PR未触发自动检查或检查不完整
- mitigation:
  落地lint test build secret-scan dependency-scan
- owner:
  Mia
- severity:
  高
- probability:
  高
- status:
  Open
- todo_flag:
  OPTIONAL_INFO_FROM_EMA

## 记录 005
- risk_id:
  R-005
- risk:
  审批规则不清导致责任冲突
- impact:
  发布延迟或错误放行
- trigger_condition:
  PR涉及跨域改动但无强制审批人
- mitigation:
  配置CODEOWNERS并固化目录审批规则
- owner:
  Shared
- severity:
  中
- probability:
  高
- status:
  In Progress
- todo_flag:
  TODO_REQUIRED_FROM_MIA

## 记录 006
- risk_id:
  R-006
- risk:
  发布窗口未定义导致高峰变更
- impact:
  用户体验受损与业务波动
- trigger_condition:
  在业务高峰执行常规发布
- mitigation:
  设定固定发布窗口与冻结窗口
- owner:
  Mia
- severity:
  中
- probability:
  中
- status:
  In Progress
- todo_flag:
  TODO_REQUIRED_FROM_MIA

## 记录 007
- risk_id:
  R-007
- risk:
  回滚预案缺失导致故障扩大
- impact:
  故障恢复时间延长并扩大影响
- trigger_condition:
  发布后出现P1问题且无可用回滚基线
- mitigation:
  已具备Runbook但需完成实战演练
- owner:
  Mia
- severity:
  高
- probability:
  中
- status:
  In Progress
- todo_flag:
  OPTIONAL_INFO_FROM_EMA

## 记录 008
- risk_id:
  R-008
- risk:
  密钥与配置管理不规范
- impact:
  潜在安全泄露与环境故障
- trigger_condition:
  凭据散落在本地或仓库明文
- mitigation:
  启用密钥托管与secret-scan并最小化访问权限
- owner:
  Mia
- severity:
  高
- probability:
  中
- status:
  Open
- todo_flag:
  OPTIONAL_INFO_FROM_EMA

## 记录 009
- risk_id:
  R-009
- risk:
  内容与分析变更越权
- impact:
  非授权角色修改关键目录
- trigger_condition:
  角色权限未按目录白名单实施
- mitigation:
  按目录分组授权并在CI加路径策略检查
- owner:
  Shared
- severity:
  中
- probability:
  中
- status:
  Open
- todo_flag:
  TODO_REQUIRED_FROM_MIA

## 记录 010
- risk_id:
  R-010
- risk:
  发布后验证不足导致隐性问题滞留
- impact:
  问题发现滞后且修复成本上升
- trigger_condition:
  发布后2小时内未完成监控和业务验收
- mitigation:
  QA与Runbook已就绪但需上线演练闭环
- owner:
  Shared
- severity:
  中
- probability:
  中
- status:
  In Progress
- todo_flag:
  TODO_REQUIRED_FROM_MIA
