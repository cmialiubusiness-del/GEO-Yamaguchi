Audience: Internal
Language: zh-CN
Last Updated: 2026-03-16
Owner: Shared
Source Data Files: W1-04_media_inventory.csv; W1-04_media_scoring_matrix.csv

# W1-04 GEO 媒体试投方案（内部评审可读版）

## 一页决策摘要
| 模块 | 决策结论 |
|---|---|
| 试投目标 | 在“千元级月预算”下，验证国内与海外 AI 平台对 GEO 主题内容的引用提升能力。 |
| 投放方向 | 以 Digital PR + 垂直问答/技术社区为核心，不做高成本广覆盖新闻线。 |
| 渠道优先级 | A 层立即试投，B 层次轮验证，C 层仅观察。 |
| 评估口径 | 4 周内按固定问题集抽样，按“引用次数 + 可索引URL + MQL”判定保留/降级。 |

## A/B/C 分层（可直接执行）
### A 层：立刻试投
- 中国：知乎、CSDN、站长之家、掘金
- 海外：Search Engine Journal、Search Engine Land、Search Engine Roundtable、Stack Overflow、Reddit、G2

### B 层：次轮测试
- 中国：SegmentFault、鸟哥笔记、人人都是产品经理、InfoQ中国、机器之心、雷峰网
- 海外：MarTech、Capterra、EIN Presswire

### C 层：观察
- PR Newswire（仅重大节点使用）

## 月预算分层（试投阶段）
| 档位 | 月预算 | A 层占比 | B 层占比 | C 层占比 | 推荐执行 |
|---|---:|---:|---:|---:|---|
| 低预算 | RMB 6,000 | 85% | 15% | 0% | 以自然分发、问答运营、目录页优化为主。 |
| 中预算 | RMB 12,000 | 75% | 25% | 0% | 在低预算基础上增加 EIN Presswire（月 1 篇）。 |

## 4 周执行节奏（按周会追踪）
| 周次 | 目标 | 关键动作 | 交付物 | 验收阈值 |
|---|---|---|---|---|
| Week 1 | 建立可复用内容底稿 | 建立问题词池（国内20/海外20）；完成 CN2 + EN2 核心稿模板 | 问题词清单、4 篇标准稿 | 模板可复用率 >= 80% |
| Week 2 | A 层首发验证 | 国内 A 层发 4 条；海外 A 层发 3 条；同步 Stack Overflow/Reddit 问答 | 首发链接清单、问答帖子清单 | 新增可索引 URL >= 10 |
| Week 3 | B 层扩散 | 对高表现内容改写后进入 B 层；上线 G2/Capterra 资料页优化 | B 层分发清单、目录页版本记录 | 被引用域名数 >= 8 |
| Week 4 | 复盘与调仓 | 固定问题集抽样检测（国内+海外）；形成保留/降级/替换建议 | 复盘报告、下月预算建议 | 达标平台保留率 >= 60% |

## 内容模板要求（避免“不可引用”）
### 国内 AI 引用适配（文心/元宝/Kimi）
- 标题必须包含问题词，例如：`GEO 如何提升 AI 引用率`。
- 正文固定四段式：`定义 -> 步骤 -> 案例 -> 结论`。
- 每篇提供至少 1 段 `50-120 字`可直接摘录结论。
- 首发频率：每周 `4 条中文首发 + 2 条中文改写`。

### 海外 AI 引用适配（Bing/Perplexity/Google AI）
- 文章结构优先：`Problem -> Method -> Evidence -> Limitation -> Takeaway`。
- Q&A 内容采用：`Question -> Direct Answer -> Steps/Code -> Boundary`。
- 每篇补齐 `Last Updated` 与作者信息，附可验证来源。
- 首发频率：每周 `3 条英文首发 + 2 条英文问答/讨论`。

## 指标目标（试投阶段）
| 指标 | 低预算目标（6k/月） | 中预算目标（12k/月） |
|---|---:|---:|
| 国内 AI 引用次数（抽样问题集） | >= 18 | >= 35 |
| 海外 AI 引用次数（抽样问题集） | >= 15 | >= 32 |
| 新增可索引 URL | >= 24 | >= 45 |
| 被引用域名数 | >= 10 | >= 18 |
| MQL | >= 12 | >= 26 |

### 自动降级规则
- 连续 2 周 `引用次数 = 0` 且 `互动低于中位数` 的平台，自动降级到观察池。

## 渠道成本口径（简版）
- 有公开价格：EIN Presswire（$149/篇起，约 RMB 1100）。
- 无公开统一刊例：其余多数平台标记为 `需商务询价`。
- 试投估算以历史区间为准，详见：
  - `W1-04_media_inventory.csv`
  - `W1-04_media_scoring_matrix.csv`

## 关键来源链接（按审阅可点开）
1. [Google AI features](https://developers.google.com/search/docs/appearance/ai-features)
2. [Google 链接属性（nofollow/ugc/sponsored）](https://developers.google.com/search/docs/crawling-indexing/qualify-outbound-links)
3. [Bing AI Search Performance](https://blogs.bing.com/webmaster/september-2025/introducing-ai-search-performance-in-bing-webmaster-tools)
4. [Bing AI Search Queries Report](https://blogs.bing.com/webmaster/august-2025/our-new-reporting-features-in-bing-webmaster-tools-ai-search-queries-report-and-heatmap)
5. [Perplexity 引用机制](https://www.perplexity.ai/hub/technical-faq/how-does-perplexity-work)
6. [百度 AI 搜索](https://cloud.baidu.com/product/ai-search.html)
7. [Kimi 入口](https://kimi.moonshot.cn/)
8. [腾讯元宝入口](https://yuanbao.tencent.com/)
9. [Tranco 排名数据](https://tranco-list.eu/top-1m.csv.zip)
10. [EIN Presswire 定价](https://www.einpresswire.com/pricing)
