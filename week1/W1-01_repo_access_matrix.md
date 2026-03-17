Audience: Internal
Language: zh-CN
Last Updated: 2026-03-17
Owner: Mia

# W1-01 仓库权限矩阵（Mia单人执行）

## 1) 当前仓库状态
- 路径：`/Users/mia/Documents/Codex/GEO/GEO-Yamaguchi`
- 远程：`origin=git@github.com:cmialiubusiness-del/GEO-Yamaguchi.git`
- 分支：`main`
- 自动推送：本地 `.githooks/post-commit`、`.githooks/post-rewrite` 已配置

## 2) 角色与权限

| 角色 | read | write | review | merge | release | admin | 说明 |
|---|---|---|---|---|---|---|---|
| Mia | Y | Y | Y | Y | Y | Y | 主 Owner，负责策略、代码与发布 |
| Codex（执行助手） | Y | Y | N/A | N/A | N/A | N/A | 在 Mia 授权下执行本地改动与命令 |
| 外部协作者（可选） | Y | 受控 | 受控 | N | N | N | 仅在临时协作场景启用 |

## 3) 推荐平台配置
- GitHub 分支保护：`main`（禁止直推、要求状态检查）。
- 必须检查：`lint`、`unit-test`、`build`、`secret-scan`、`dependency-scan`。
- CODEOWNERS：关键目录默认由 `@Mia` 审核。
- Secrets：仅保留上线必需的最小集合。

## 4) 当前缺口
- 尚未确认 `.github/workflows/` 最小 CI。
- 尚未确认 CODEOWNERS 与 PR 模板是否已上线。
- 尚未形成“平台权限截图 + 配置导出”归档。

## 5) 本周待办
- TODO_REQUIRED_FROM_MIA：补齐 CI Workflow 与 Required Checks。
- TODO_REQUIRED_FROM_MIA：补齐 CODEOWNERS 与 PR 模板。
- TODO_REQUIRED_FROM_MIA：完成权限与分支保护截图归档。
- 可选外部输入：见 `week1/EMA_OPTIONAL_INPUTS_CHECKLIST.md`。
