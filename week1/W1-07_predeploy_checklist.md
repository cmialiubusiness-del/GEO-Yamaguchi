Audience: Internal
Language: zh-CN
Last Updated: 2026-03-16
Owner: Mia

# W1-07 预发布清单

## 1. 适用前提
- 当前生产站判定为未达到 W1-07 上线标准。
- 本清单用于预发环境或候选发布版本的放行前检查。

## 2. 环境变量

```bash
export DOMAIN=yamaguchitech.cn
export BASE=https://$DOMAIN
```

## 3. 发布前阻塞清理

| 编号 | 检查项 | 状态 | 责任人 | 完成标准 |
|---|---|---|---|---|
| P-01 | 主域统一 | NOT VERIFIED | Mia | `www`、裸域、http 全部 301 到唯一主域 |
| P-02 | robots 发布 | NOT VERIFIED | Mia | `/robots.txt` 返回 200 且包含 `Sitemap:` |
| P-03 | sitemap 发布 | NOT VERIFIED | Mia | `/sitemap.xml` 返回 200 且可被 XML 校验 |
| P-04 | 三语 metadata | NOT VERIFIED | Mia | `/`、`/en`、`/tw` 的标题与描述不重复且语种正确 |
| P-05 | canonical 与 hreflang | NOT VERIFIED | Mia | 根页与模板页均存在并闭环 |
| P-06 | schema 可见 | NOT VERIFIED | Mia | 主页和模板页均能抓到对应 JSON-LD |
| P-07 | 埋点准备度 | NOT VERIFIED | Mia | GA4/GTM 存在且关键事件可在 DebugView 看到 |
| P-08 | 站长平台归档 | NOT VERIFIED | Mia | GSC/Bing/百度提交截图或导出文件已归档 |
| P-09 | 发布路由可用 | NOT VERIFIED | Mia | 服务页、FAQ、资源页、案例页按范围上线 |
| P-10 | 三语内容复核 | NOT VERIFIED | Mia | 无错语种、无跨语言混写、无占位符 |

## 4. 预发布核验命令

### 4.1 主域与 301 规范化

```bash
curl -sI https://$DOMAIN | head -n 5
curl -sI https://www.$DOMAIN | head -n 5
curl -sI http://$DOMAIN | head -n 5
curl -sI http://www.$DOMAIN | head -n 5
```

判定标准：
- 仅保留一个主域返回 `200`。
- 其余入口全部 `301` 到同一规范 URL。

### 4.2 robots 与 sitemap

```bash
curl -sI "$BASE/robots.txt" | head -n 5
curl -s "$BASE/robots.txt"
curl -sI "$BASE/sitemap.xml" | head -n 5
curl -s "$BASE/sitemap.xml" | xmllint --noout -
```

判定标准：
- `robots.txt` 和 `sitemap.xml` 均返回 `HTTP 200`。
- `robots.txt` 至少包含 `Disallow: /api/`、`Disallow: /preview/`、`Sitemap: https://$DOMAIN/sitemap.xml`。
- `sitemap.xml` 可被 `xmllint` 通过。

### 4.3 发布路由抽样

```bash
for u in \
  "$BASE/services/baidu-ads" \
  "$BASE/en/services/baidu-ads" \
  "$BASE/tw/services/baidu-ads" \
  "$BASE/faq/what-is-xiaohongshu-marketing" \
  "$BASE/resources/china-market-entry-guide"
do
  curl -sI "$u" | head -n 1
done
```

判定标准：
- 抽样路由全部返回 `HTTP 200`。

### 4.4 canonical / hreflang / schema 抽样

```bash
python3 - <<'PY'
import re, subprocess
urls = [
    "https://yamaguchitech.cn/",
    "https://yamaguchitech.cn/en",
    "https://yamaguchitech.cn/tw",
    "https://yamaguchitech.cn/services/baidu-ads",
    "https://yamaguchitech.cn/en/services/baidu-ads",
    "https://yamaguchitech.cn/tw/services/baidu-ads",
]
for url in urls:
    html = subprocess.check_output(["curl", "-k", "-sS", "--max-time", "20", url], text=True)
    canonical = re.findall(r'<link[^>]+rel=["\\\']canonical["\\\'][^>]*href=["\\\']([^"\\\']+)', html, re.I)
    hreflang = re.findall(r'<link[^>]+hreflang=["\\\']([^"\\\']+)["\\\'][^>]*href=["\\\']([^"\\\']+)', html, re.I)
    schema = re.findall(r'"@type"\\s*:\\s*"([^"]+)"', html)
    print(url)
    print("canonical", canonical)
    print("hreflang", hreflang)
    print("schema", sorted(set(schema)))
    print("---")
PY
```

判定标准：
- 每页仅 1 条 canonical。
- 服务页至少出现 `zh-CN`、`en`、`zh-TW`、`x-default`。
- 对应模板能命中 `Organization`、`Service`、`FAQPage`、`BreadcrumbList`。

### 4.5 三语 metadata 唯一性

```bash
python3 - <<'PY'
import re, subprocess
urls = [
    "https://yamaguchitech.cn/",
    "https://yamaguchitech.cn/en",
    "https://yamaguchitech.cn/tw",
]
rows = []
for url in urls:
    html = subprocess.check_output(["curl", "-k", "-sS", "--max-time", "20", url], text=True)
    title = re.search(r'<title>(.*?)</title>', html, re.I | re.S)
    desc = re.search(r'<meta[^>]+name=["\\\']description["\\\'][^>]*content=["\\\']([^"\\\']+)', html, re.I)
    rows.append((url, title.group(1).strip() if title else "-", desc.group(1).strip() if desc else "-"))
for row in rows:
    print(row)
print("unique_title_count", len({r[1] for r in rows}))
print("unique_desc_count", len({r[2] for r in rows}))
PY
```

判定标准：
- 三个语种标题与描述均应为各自语种内容。
- `unique_title_count=3` 且 `unique_desc_count=3`。

### 4.6 埋点基础脚本

```bash
python3 - <<'PY'
import re, subprocess
html = subprocess.check_output(["curl", "-k", "-sS", "--max-time", "20", "https://yamaguchitech.cn/"], text=True)
checks = {
    "googletagmanager": bool(re.search(r"googletagmanager", html, re.I)),
    "google-analytics": bool(re.search(r"google-analytics", html, re.I)),
    "gtag(": bool(re.search(r"gtag\\(", html)),
    "dataLayer": bool(re.search(r"dataLayer", html)),
    "GTM-ID": bool(re.search(r"GTM-[A-Z0-9]+", html)),
    "GA4-ID": bool(re.search(r"\\bG-[A-Z0-9]{4,}\\b", html)),
}
for k, v in checks.items():
    print(k, v)
PY
```

判定标准：
- 至少命中一类合法埋点容器。
- 不接受仅靠字符串误命中判定通过。

### 4.7 站长平台验证与归档

```bash
python3 - <<'PY'
import re, subprocess
html = subprocess.check_output(["curl", "-k", "-sS", "--max-time", "20", "https://yamaguchitech.cn/"], text=True)
for label, pattern in [
    ("google", r"google-site-verification"),
    ("bing", r"msvalidate\\.01|bing-site-verification"),
    ("baidu", r"baidu-site-verification"),
]:
    print(label, bool(re.search(pattern, html, re.I)))
PY

find week1 -type f | rg 'ga4_debug_screenshot_|qa_signoff_|search[_ -]?console|bing|baidu|webmaster|site-verification'
```

判定标准：
- 页面存在站长平台验证方式，或能提供后台截图。
- 仓库或既定归档目录中存在提交证据文件。

## 5. 人工核验
- 在浏览器中切换 `zh-CN -> en -> zh-TW`，确认语言切换后 URL、标题、正文语言同步变化。
- 在 FAQ 页展开问答，确认 DebugView 出现 `faq_expand`。
- 点击首页和服务页 CTA，确认 DebugView 出现 `cta_click`。
- 提交一次测试表单，确认 `form_submit_success`。
- 抽检首页与页脚，确认出现 `/services`、`/cases`、`/resources`、`/faq` 入口。

## 6. 证据归档要求
- 命令日志：`qa_command_log_2026-03-16.txt`
- 人工核验记录：`qa_manual_check_2026-03-16.md`
- GA4 截图：`ga4_debug_screenshot_2026-03-16.png`
- GSC/Bing/百度提交截图：`gsc_submit_2026-03-16.*`、`bing_submit_2026-03-16.*`、`baidu_submit_2026-03-16.*`
- 最终签署：`qa_signoff_2026-03-16.md`

## 7. 放行结论规则
- 任一 P0 或 P1 阻塞项未关闭：No-Go。
- 所有命令检查项通过且证据已归档：可进入最终签署。
- Go/No-Go 建议：当前 No-Go
- 责任人：Mia 负责技术项闭环，Mia 负责内容和归档复核。
