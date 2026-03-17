Audience: Internal
Language: zh-CN
Last Updated: 2026-03-16
Owner: Shared

# GEO 对外发布交付说明（给网站团队）

## 1) 直接给开发团队的主文件
- 中文总稿（完整内容源）：`/Users/mia/Documents/Codex/GEO/GEO-Yamaguchi/week1/kb/25_publish_geo_articles_zh-CN.md`
- 英文总稿（完整内容源）：`/Users/mia/Documents/Codex/GEO/GEO-Yamaguchi/week1/kb/26_publish_geo_articles_en.md`
- 中文分篇（逐页发布）：`/Users/mia/Documents/Codex/GEO/GEO-Yamaguchi/week1/kb/publish_articles_external/zh-CN/`
- 英文分篇（逐页发布）：`/Users/mia/Documents/Codex/GEO/GEO-Yamaguchi/week1/kb/publish_articles_external/en/`
- 预览入口（产品/运营直接查看）：`/Users/mia/Documents/Codex/GEO/GEO-Yamaguchi/week1/kb/28_geo_articles_preview_index.html`

建议交付开发时以“分篇目录 + 预览页”作为主入口，以“中英文总稿”作为审校与回溯依据。

## 2) 页面渲染规范（必须按此结构）
每篇文章统一包含以下模块，顺序不可改：
1. 页面信息
2. TL;DR
3. 正文主体（含方法、步骤、场景、误区等）
4. FAQ
5. 发布清单

### 字段映射（Markdown -> 页面）
- `Slug` -> 路由路径（前后端统一使用，不要二次改写）
- `Meta Title` -> `<title>` 与 OG title
- `Meta Description` -> meta description 与 OG description
- `TL;DR` -> 首屏摘要模块（建议 3 条）

## 3) 双语与URL规则
- 中文与英文必须同编号一一对应：`GEO-201` 到 `GEO-212`。
- 中文 slug 位于 `/insights/...`；英文 slug 位于 `/en/insights/...`。
- 不允许出现“只有中文无英文”或“标题不一致”的情况。

## 4) 样式与可读性要求
- 正文最小渲染宽度建议 680px-760px，行高 >= 1.6。
- 支持二级/三级标题、列表、加粗问答。
- FAQ 建议使用折叠组件或锚点导航。
- 证据来源保持可复制文本形态，便于后续审计。

## 5) 发布前 QA 清单
- 禁止内部词：`TODO_REQUIRED_FROM_MIA`、`长文版`、`longform`、`内部测试`。
- 不得保留未填字段、占位符或草稿标注。
- 中英文 Meta 信息与 slug 必须对齐。
- 文中不得出现对收益的绝对化承诺。
- 引用第三方观点时仅做摘要与改写，不粘贴长段原文。

## 6) 数据与来源状态
- Notion 主文档（S44）已验证公开可读并完成抽取。
- Drive 文件夹（S45）已验证公开可读并完成文件清单与说明文档抽取。
- 当前版本无待补输入项，可直接进入网站开发与发布流程。

## 7) 导出包（给跨团队同步）
- 导出目录：`/Users/mia/Documents/Codex/GEO/GEO-Yamaguchi/week1/kb/export_geo_external_publish_pack_2026-03-16/`
- 导出压缩包：`/Users/mia/Documents/Codex/GEO/GEO-Yamaguchi/week1/kb/export_geo_external_publish_pack_2026-03-16.zip`

