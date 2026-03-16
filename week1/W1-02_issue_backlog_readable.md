Audience: Internal
Language: zh-CN
Last Updated: 2026-03-11
Owner: Shared
Audit Datetime: 2026-03-11 16:18:57 HKT (+0800)
Source Data File: W1-02_issue_backlog.csv
Record Count: 12

# W1-02_issue_backlog（可读版）

## 字段列表
- issue_id
- 问题
- 严重度
- 影响
- 工作量
- 责任人
- 建议修复周次
- 性质
- 验收标准
- 证据

## 记录 001
- issue_id:
  SEO-001
- 问题:
  robots.txt 返回 404
- 严重度:
  Critical
- 影响:
  爬虫抓取规则缺失并降低抓取可控性
- 工作量:
  S
- 责任人:
  Ema
- 建议修复周次:
  W1
- 性质:
  事实
- 验收标准:
  https://yamaguchitech.cn/robots.txt 返回 200 且含 Allow/Disallow 与 sitemap 声明
- 证据:
  https://yamaguchitech.cn/robots.txt

## 记录 002
- issue_id:
  SEO-002
- 问题:
  sitemap.xml 返回 404
- 严重度:
  Critical
- 影响:
  索引发现效率低且无法提交完整 URL 地图
- 工作量:
  S
- 责任人:
  Ema
- 建议修复周次:
  W1
- 性质:
  事实
- 验收标准:
  https://yamaguchitech.cn/sitemap.xml 返回 200 且包含 / /en /tw 及核心子页
- 证据:
  https://yamaguchitech.cn/sitemap.xml

## 记录 003
- issue_id:
  SEO-003
- 问题:
  三语页面缺失 canonical
- 严重度:
  High
- 影响:
  重复 URL 信号无法归并并影响索引稳定性
- 工作量:
  S
- 责任人:
  Ema
- 建议修复周次:
  W1
- 性质:
  事实
- 验收标准:
  首页与三语页均存在自引用 canonical 标签
- 证据:
  https://yamaguchitech.cn

## 记录 004
- issue_id:
  SEO-004
- 问题:
  三语页面缺失 hreflang
- 严重度:
  High
- 影响:
  多语言版本无法正确互相标注导致地域语言匹配差
- 工作量:
  S
- 责任人:
  Ema
- 建议修复周次:
  W1
- 性质:
  事实
- 验收标准:
  / /en /tw 互相声明 hreflang 与 x-default
- 证据:
  https://yamaguchitech.cn/en

## 记录 005
- issue_id:
  SEO-005
- 问题:
  三语 title/description/keywords 完全重复
- 严重度:
  High
- 影响:
  语言意图错配并降低多语搜索相关性
- 工作量:
  M
- 责任人:
  Mia
- 建议修复周次:
  W2
- 性质:
  事实
- 验收标准:
  三语元数据唯一化且与页面语言一致
- 证据:
  https://yamaguchitech.cn/tw

## 记录 006
- issue_id:
  SEO-006
- 问题:
  所有审计页 h1=0
- 严重度:
  High
- 影响:
  主题主标题缺失影响页面语义与可理解性
- 工作量:
  S
- 责任人:
  Ema
- 建议修复周次:
  W2
- 性质:
  事实
- 验收标准:
  每个页面至少 1 个语义清晰且唯一的 h1
- 证据:
  https://yamaguchitech.cn

## 记录 007
- issue_id:
  SEO-007
- 问题:
  图片 alt 质量低（33 图仅 6 个非空）
- 严重度:
  Medium
- 影响:
  图像搜索与可访问性信号弱
- 工作量:
  M
- 责任人:
  Ema
- 建议修复周次:
  W3
- 性质:
  事实
- 验收标准:
  关键业务图片 alt 非空覆盖率 >= 90%
- 证据:
  https://yamaguchitech.cn

## 记录 008
- issue_id:
  SEO-008
- 问题:
  结构化数据缺失（JSON-LD=0）
- 严重度:
  High
- 影响:
  搜索增强展示与机器可引用能力不足
- 工作量:
  M
- 责任人:
  Ema
- 建议修复周次:
  W2
- 性质:
  事实
- 验收标准:
  核心页上线 Organization/WebSite/Breadcrumb/FAQ 等 JSON-LD 并通过校验
- 证据:
  https://yamaguchitech.cn

## 记录 009
- issue_id:
  SEO-009
- 问题:
  可抓取内链极弱（每页仅 1 条站内 a 链接）
- 严重度:
  High
- 影响:
  深层页面发现与权重传递能力不足
- 工作量:
  M
- 责任人:
  Ema
- 建议修复周次:
  W3
- 性质:
  事实
- 验收标准:
  导航与正文形成可抓取文本链接网络（每页>=15 条站内链接）
- 证据:
  https://yamaguchitech.cn

## 记录 010
- issue_id:
  SEO-010
- 问题:
  品牌词英文检索存在实体混淆
- 严重度:
  Medium
- 影响:
  Global 品牌召回与信任链路受损
- 工作量:
  M
- 责任人:
  Mia
- 建议修复周次:
  W3
- 性质:
  推断
- 验收标准:
  统一英文品牌命名并构建品牌实体页与外链一致性
- 证据:
  https://www.bing.com/search?q=YamaguchiTech

## 记录 011
- issue_id:
  SEO-011
- 问题:
  核心服务词下域名可见度弱
- 严重度:
  High
- 影响:
  获客词流量份额低
- 工作量:
  L
- 责任人:
  Shared
- 建议修复周次:
  W4
- 性质:
  推断
- 验收标准:
  服务页集群上线并进入核心服务词前 20
- 证据:
  https://www.bing.com/search?q=Xiaohongshu+marketing+agency

## 记录 012
- issue_id:
  SEO-012
- 问题:
  GEO 真值基线缺失（模型端到端不可复验）
- 严重度:
  Medium
- 影响:
  无法建立可信 GEO KPI 追踪
- 工作量:
  M
- 责任人:
  Shared
- 建议修复周次:
  W4
- 性质:
  事实
- 验收标准:
  固定 3 个模型 + 固定提示词 + 20 问复测并沉淀周报
- 证据:
  https://www.bing.com/search?q=site%3Ayamaguchitech.cn
