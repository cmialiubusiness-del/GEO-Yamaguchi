Audience: Internal
Language: zh-CN
Last Updated: 2026-03-17
Owner: Mia
Status: Active (Supersedes handover-based plan)

# GEO-Yamaguchi 4周 Master Plan（Mia单人执行版）

## 0) 计划变更声明
- 本版已移除“交接给 Ema 技术团队”的流程。
- 执行口径改为：Mia 直接主导策略 + 内容 + 前端落地（借助 Codex）。
- 如需 Ema 团队提供信息，仅作为“可选输入”，不作为主流程阻塞；见：`week1/EMA_OPTIONAL_INPUTS_CHECKLIST.md`。

## 1) 目标与边界
- 站点范围：`https://www.yamaguchitech.cn` 三语站（`/`、`/en`、`/tw`）。
- 业务目标：
  - 新增并上线 GEO 业务承接页（可抓取、可索引、可转化）。
  - 同步提升品牌 SEO（中国 + 海外）与品牌 GEO（AI 可引用度）。
  - 4周内形成可持续执行的“内容-分发-收录-复盘”闭环。
- 语言规则：
  - 内部文档：中文（zh-CN）。
  - 对外发布内容：简体中文（zh-CN）+ 英文（en）。
  - 站点保留三语路由（含 `/tw`），但本轮内容生产主轨为 `zh-CN + en`。

## 2) 成功标准（4周末）
- 技术底座：
  - `robots.txt`、`sitemap.xml` 返回 200。
  - 根页与新增模板页 canonical/hreflang 正确。
  - Organization/Service/FAQ/Breadcrumb JSON-LD 可抓取。
- 内容与承接：
  - GEO 服务页、FAQ 页、案例模板页、资源页全部上线并可抓取。
  - 新增内容页至少 12 个 URL（zh-CN + en 成对发布）。
- 分发与收录：
  - 中国轨与海外轨均完成首轮分发 + 收录提交。
  - 新增 URL 全部进入 GSC/Bing/百度提交队列，状态可追踪。
- 结果信号：
  - 品牌词与核心服务词的索引覆盖、曝光、CTR 出现上升趋势。
  - 形成周报机制与后8周路线图。

## 3) 执行原则（中国 vs 海外）
- 中国轨（Baidu + 内容社区）：
  - 更重视页面可抓取、更新频率、中文问题词覆盖、平台内容分发密度。
  - 分发重心：知乎、公众号、小红书、CSDN/站长类平台。
- 海外轨（Google/Bing + 专业社区）：
  - 更重视实体一致性、英文内容可信度、结构化数据、权威引用。
  - 分发重心：LinkedIn、Medium、Quora、行业目录/工具榜单。

## 4) 角色定义（Mia单人执行）
- Mia：策略、内容、技术落地、发布、监控、复盘全链路 Owner。
- Codex：执行助手（代码修改、批量文档生成、检查脚本、任务模板）。
- 外部可选输入：见 `week1/EMA_OPTIONAL_INPUTS_CHECKLIST.md`。

## 5) 4周时间线（High-level）

### Week 1：基线与上线准备（审计 + 资料库 +技术基建）
目标：把“该做什么”和“先修什么”定清楚，并把上线所需素材准备齐。

1. W1-Audit-01 品牌 SEO/GEO 现状复核（中国/海外分轨）
- 动作：复跑站点技术审计、品牌词/服务词SERP、AI提及抽样。
- 产物：`W1-02` 基线更新、问题优先级清单。
- DoD：P0/P1 问题有证据、有 Owner、有截止日期。

2. W1-Media-02 第三方媒体决策调研
- 动作：筛选目标媒体，按“可投放入口/成本/收录潜力/回链价值”打分。
- 产物：媒体分层名单（A/B/C）+ 首批分发位清单。
- DoD：每个平台都有“是否进入首批”的决策依据。

3. W1-KB-03 GEO资料库建设（上线前）
- 动作：整理品牌事实表、服务事实表、FAQ事实表、案例事实表、术语库。
- 产物：内部中文版 KB + 对外双语素材包。
- DoD：任一页面写作都可直接引用事实表，不再临时找资料。

4. W1-Tech-04 三语技术底座修复（Mia直接执行）
- 动作：metadata/canonical/hreflang/robots/sitemap/schema/GA4基础埋点。
- 产物：PR + 验证日志。
- DoD：核心检查项达到可上线标准。

### Week 2：核心页面上线（GEO承接页 + FAQ + 案例模板）
目标：让站点具备“能承接、能解释、能转化”的 GEO 页面体系。

1. W2-Page-01 三语 metadata 独立映射（/ /en /tw）
2. W2-Page-02 GEO 服务页（zh-CN + en）上线
3. W2-Page-03 FAQ 页面（zh-CN + en）上线
4. W2-Page-04 案例页模板 + 首批案例上线
5. W2-Tech-05 Schema 注入（Organization/Service/FAQ/Breadcrumb）
6. W2-Tech-06 CTA/表单/语言切换事件埋点

DoD（Week 2）：
- 页面可访问、可抓取、可索引、可测量。
- 新增页面与首页/导航/页脚形成明确内链。

### Week 3：首批内容发布 + 中国/海外分发收录
目标：把内容推向搜索与AI检索生态，建立“发布即收录”的操作节奏。

1. W3-Content-01 首批内容发布（8 URL，zh-CN+en）
2. W3-CN-02 中国轨分发（知乎/公众号/小红书）
3. W3-CN-03 百度收录提交（普通收录+快速抓取）
4. W3-Global-04 海外轨分发（LinkedIn/Medium/Quora）
5. W3-Global-05 GSC/Bing/IndexNow 提交
6. W3-SEO-06 内链与锚文本修正

DoD（Week 3）：
- 每条分发均含回链与 CTA。
- 收录提交有日志、可追踪。

### Week 4：第二批内容 + 迭代优化 + 下周期计划
目标：基于真实数据做优化，形成稳定增长机制。

1. W4-Content-01 第二批内容发布（4 URL，zh-CN+en）
2. W4-SEO-02 低 CTR 页面改标题与摘要
3. W4-GEO-03 AI 提及监测（30关键词）
4. W4-PR-04 低成本外链与品牌提及
5. W4-Review-05 4周复盘 + 下8周路线图

DoD（Week 4）：
- 输出可量化复盘（收录、曝光、CTR、提及率）。
- 形成下一周期优先级任务池。

## 6) Mia可直接用 Codex 完成 vs 需人工操作

### 可由 Mia + Codex 直接完成
- 前端代码修改（metadata、schema、页面结构、内链、埋点代码）。
- 任务拆解与 Jira/Notion 模板生成。
- 内容大纲、FAQ草案、案例结构草案、分发文案草案。
- QA 检查脚本、发布检查清单、复盘报告模板。

### 需 Mia 人工在平台完成（Codex可给步骤）
- GSC/Bing/百度站长平台验证与提交操作。
- LinkedIn/Medium/Quora/知乎/公众号/小红书账户发布。
- GA4/GTM 后台配置确认与 DebugView 截图归档。
- GitHub 仓库权限、分支保护和 Secrets 配置点选。

## 7) 风险与应对
- 风险1：三语路由与内容不一致导致 hreflang 冲突。
  - 应对：上线前强制执行三语抽样检查。
- 风险2：内容发布量上来但收录慢。
  - 应对：中国轨与海外轨分别走主动提交与外部分发回链。
- 风险3：单人执行节奏过载。
  - 应对：按 P0/P1/P2 排序，只保证高收益动作先闭环。

## 8) 本周立刻执行（今天开始）
1. 先跑 W1-Audit-01：更新当前真实基线（含 3 语言与中国/海外 SERP 抽样）。
2. 并行跑 W1-Media-02：敲定首批可投放媒体与预算。
3. 启动 W1-KB-03：完成资料库 5 张事实表。
4. 进入 W1-Tech-04：按检查清单逐项修复并提交 PR。

## 9) 关联文档
- Jira任务模板：`week1/JIRA_TEMPLATE_4W_MIA_ONLY.tsv`
- Ema可选输入清单：`week1/EMA_OPTIONAL_INPUTS_CHECKLIST.md`
- W1上线执行包：`week1/W1-07_release_execution.md`
