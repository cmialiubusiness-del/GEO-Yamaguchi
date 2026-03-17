Audience: Internal
Language: zh-CN
Last Updated: 2026-03-17
Owner: Mia

# W1-01 分支与 PR 治理规范（Mia单人执行）

## 1) 适用范围
- 适用于 `GEO-Yamaguchi` 仓库的代码、配置、内容、数据文档变更。
- 目标：在单人执行条件下保持可追溯、可回滚、可审计。

## 2) 分支策略
- 主干分支：`main`。
- 工作分支：
  - `feat/<ticket>-<short-desc>`
  - `fix/<ticket>-<short-desc>`
  - `docs/<ticket>-<short-desc>`
  - `chore/<ticket>-<short-desc>`
- 发布分支：`release/<YYYYMMDD>-<version>`。
- 热修复分支：`hotfix/<incident>-<short-desc>`。

## 3) 提交规范
- 使用 Conventional Commits：`feat|fix|docs|chore|refactor|test(scope): 描述`。
- 每次提交只做一类改动，保证可回滚。
- Commit message 尾部附任务号：`Refs: Wx-xx`。

## 4) PR 最低要求
- PR 标题：`[类型] 简述 (ticket)`。
- PR 描述必须包含：变更背景、影响范围、验证步骤、回滚方式。
- 必须通过检查项：
  - `lint`
  - `unit-test`
  - `build`
  - `dependency-scan`
  - `secret-scan`
  - `policy-check`

## 5) 审核与合并规则（单人模式）
- 技术与业务目录由 Mia 统一评审。
- 合并前必须满足：
  - 检查项全绿。
  - 关键变更已做本地或预发验证。
  - 回滚步骤已写入 PR 描述。
- 合并方式：仅 `Squash and Merge`。
- 禁止直接 push 到受保护分支（如平台策略允许请务必开启保护）。

## 6) 热修复规则
- 触发条件：生产故障、核心链路中断、安全紧急问题。
- 执行流程：
  - 从 `main` 切 `hotfix/*`。
  - 仅提交最小修复。
  - 至少通过 `build + unit-test + secret-scan`。
  - 合并后立刻打 Tag，24小时内补复盘。

## 7) 待办
- TODO_REQUIRED_FROM_MIA：在 GitHub 启用 `main` 分支保护与 Required Checks。
- TODO_REQUIRED_FROM_MIA：新增 PR 模板与 `CODEOWNERS`。
- 可选外部输入：见 `week1/EMA_OPTIONAL_INPUTS_CHECKLIST.md`。
