Audience: Internal
Language: zh-CN
Last Updated: 2026-03-16
Owner: Mia

# W1-07 验收报告

## 1. 验收范围与判定
- 验收日期：2026-03-16
- 验收对象：`https://yamaguchitech.cn`
- 验收方式：线上 `curl` 抽样 + 仓库交付物审阅
- 总体判定：未通过
- 发布状态结论：生产站在线，但 W1-07 范围未上线或未生效

## 2. 逐项结果

| 编号 | 核验范围 | 状态 | 证据 |
|---|---|---|---|
| V-01 | robots / sitemap 可访问性 | FAIL | `curl -k -sS -I https://yamaguchitech.cn/robots.txt` 返回 `HTTP/2 404`；`curl -k -sS -I https://yamaguchitech.cn/sitemap.xml` 返回 `HTTP/2 404`；`curl -k -sS https://yamaguchitech.cn/sitemap.xml` 返回 HTML 404 页面，不是 XML。 |
| V-02 | 主域与 301 规范化 | FAIL | `https://www.yamaguchitech.cn` 返回 `HTTP/2 200`，未 301 到主域；`http://www.yamaguchitech.cn` 返回 `HTTP/1.1 404`；仅 `http://yamaguchitech.cn` 正常 `301` 到 `https://yamaguchitech.cn/`。 |
| V-03 | 三语 metadata 唯一性 | FAIL | 线上 `/`、`/en`、`/tw` 的 `title` 全部为 `亚孖酷奇-小红书营销全链路服务`，`meta description` 也全部相同；离线 metadata 文件 `week1/kb/15_publish_metadata_zh-CN_en.tsv` 仅含 `zh-CN` 与 `en`，没有 `zh-TW`，且 `og_title` 存在 1 处重复值 `GEO for Product Pages`。 |
| V-04 | canonical / hreflang 存在性 | FAIL | 线上 `/`、`/en`、`/tw` 抽样页 `canonical` 数量均为 `0`，`hreflang` 数量均为 `0`；服务页抽样 `/services/baidu-ads`、`/en/services/baidu-ads`、`/tw/services/baidu-ads` 全部 `404`，无法形成三语闭环。 |
| V-05 | schema 可见性 | FAIL | 主页、服务页、FAQ 页、资源页抽样均未命中 `application/ld+json`、`schema.org`、`"@type"`；对应 `Organization`、`Service`、`FAQPage`、`BreadcrumbList` 均未发现。 |
| V-06 | 埋点触发准备度 | FAIL | 主页 HTML 未命中 `googletagmanager`、`google-analytics`、`gtag(`、`dataLayer`、`GTM-*`、`G-*`；仓库内未见 `ga4_debug_screenshot_*.png`、`qa_signoff_*.md` 等验收归档文件，因此关键事件触发无证据支撑。 |
| V-07 | GSC / Bing / 百度提交证据归档 | FAIL | 主页未命中 `google-site-verification`、`msvalidate.01`、`bing-site-verification`、`baidu-site-verification`；仓库内未见 GSC/Bing/百度提交截图、导出文件或回执，当前仅能确认“无归档证据”，无法确认实际提交状态。 |

## 3. 发布范围抽样

| URL | 结果 | 备注 |
|---|---|---|
| `https://yamaguchitech.cn/` | `HTTP/2 200` | 根页在线，但无 canonical/hreflang/schema |
| `https://yamaguchitech.cn/en` | `HTTP/2 200` | 英文入口在线，但 metadata 与中文相同 |
| `https://yamaguchitech.cn/tw` | `HTTP/2 200` | `/tw` 入口在线，但 metadata 与中文相同 |
| `https://yamaguchitech.cn/services/baidu-ads` | `HTTP/2 404` | 服务页未上线 |
| `https://yamaguchitech.cn/en/services/baidu-ads` | `HTTP/2 404` | 英文服务页未上线 |
| `https://yamaguchitech.cn/tw/services/baidu-ads` | `HTTP/2 404` | `/tw` 服务页未上线 |
| `https://yamaguchitech.cn/faq/what-is-xiaohongshu-marketing` | `HTTP/2 404` | FAQ 详情未上线 |
| `https://yamaguchitech.cn/resources/china-market-entry-guide` | `HTTP/2 404` | 资源页未上线 |

## 4. 补充发现
- 首页源码中未出现 `/services`、`/cases`、`/resources`、`/faq` 入口字符串，说明 W1-06 规定的四类 Hub 入口未在当前生产首页生效。
- 旧路径 `/redbook`、`/en/redbook`、`/tw/redbook` 全部返回 `HTTP/2 404`，旧路径 301 迁移未生效。
- 当前结果与 `week1/W1-02_SEO_GEO_baseline.md` 中记录的基线问题保持一致，说明基线阻塞项尚未关闭。

## 5. 验收结论
- 结论：未通过
- Go/No-Go 建议：No-Go
- 原因：SEO 基础设施、三语规范化、模板页上线、schema、埋点、站长平台归档均缺少通过证据。
- 责任人：
  - Mia：修复技术项并提交重新验收证据。
  - Mia：复核三语 metadata、内容一致性与站长平台归档完整性。
