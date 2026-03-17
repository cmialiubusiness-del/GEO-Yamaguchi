Audience: Internal
Language: zh-CN
Last Updated: 2026-03-17
Owner: Mia

# W1-07 发布执行包（Mia单人版）

## 1. 当前判定
- 当前状态：未达到上线放行标准。
- 建议：No-Go（先完成阻塞项再放行）。

## 2. P0/P1 阻塞项
- `robots.txt` 返回 404。
- `sitemap.xml` 返回 404。
- `/`、`/en`、`/tw` 缺 canonical/hreflang。
- GEO 服务页/FAQ/资源页抽样路径 404。
- Schema 与 GA4 可见性证据不足。

## 3. 本周必须闭环
1. 主域与重定向规范化。
2. robots 与 sitemap 发布并可校验。
3. 三语 head 标签（metadata/canonical/hreflang）正确。
4. 服务页、FAQ、资源页、案例页可访问并入 sitemap。
5. Schema 与 GA4 关键事件可验证。

## 4. 执行清单
- 预发布检查：`week1/W1-07_predeploy_checklist.md`
- 验收报告模板：`week1/W1-07_verification_report.md`
- 阻塞项追踪：`week1/W1-07_blockers.csv`
- 签署结论：`week1/W1-07_signoff_summary.md`

## 5. 可选外部输入
- 若需要 Ema 团队协助，仅按清单补充信息：
  - `week1/EMA_OPTIONAL_INPUTS_CHECKLIST.md`

## 6. 放行规则
- 任一 P0/P1 未关闭：No-Go。
- 全部检查项通过且证据归档：Go。
