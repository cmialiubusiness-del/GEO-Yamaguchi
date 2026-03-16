Audience: Internal
Language: zh-CN
Last Updated: 2026-03-13
Owner: Shared

# W1-03 差距地图与 4 周攻坚计划（GEO 业务线优先）

## 一、目标重述（本轮细化）
- 目标1：在官网新增并做强 GEO 业务线，不只是“有页面”，而是可被检索、可被引用、可转化。
- 目标2：把 GEO 业务线反向带动公司整体业务（小红书/中国渠道服务）的 SEO 与 GEO 可见性。

## 二、差距地图（Yamaguchi vs 精准竞品）

| 差距项 | Yamaguchi 现状 | 对标证据 | 影响 | 优先级 |
|---|---|---|---|---|
| GEO 服务入口缺失 | `yamaguchitech.cn/en` 未见 GEO/AEO/AI SEO 服务定位 | [Yamaguchi EN](https://yamaguchitech.cn/en) vs [AIPOGEO](https://www.aipogeo.com/en/) vs [NoGood AEO](https://nogood.io/answer-engine-optimization-service/) | GEO 商业词无法承接，新增业务线难被检索 | P0 |
| 基础抓取阻塞 | `robots.txt` 404、`sitemap.xml` 404 | [robots](https://yamaguchitech.cn/robots.txt) · [sitemap](https://yamaguchitech.cn/sitemap.xml) | 影响新页面索引速度和稳定性 | P0 |
| 可引用结构不足 | 当前页面 schema 信号缺失，FAQ结构缺失 | [Yamaguchi EN](https://yamaguchitech.cn/en) vs [FirstPage](https://www.firstpage.hk/seo-for-ai/) vs [NoGood](https://nogood.io/answer-engine-optimization-service/) | 在 AI/答案摘要场景中不易被引用 | P0 |
| 业务模式呈现弱 | 缺“评估报告-方案-案例”产品化叙事 | [AIPOGEO](https://www.aipogeo.com/en/)（Assessment Report/Service plan） · [Charlesworth](https://www.charlesworth-group.com/aeo-geo-optimisation-services)（Audit） | GEO 线索转化链不完整 | P1 |
| GEO 与原有业务割裂风险 | GEO 未与小红书/中国渠道服务做联动入口 | [Charlesworth sitemap](https://www.charlesworth-group.com/sitemap.xml)（GEO与Baidu/Wechat/XHS并列） | 不能放大整体业务协同 | P1 |
| 品牌词歧义 | `YamaguchiTech GEO` 结果高度混淆 | [SERP](https://search.brave.com/search?q=YamaguchiTech%20GEO&source=web) | 品牌召回弱，难进入高意图漏斗 | P1 |
| CN GEO 词数据噪声 | CN 服务词结果媒体/社区占比高，服务商识别不稳定 | [CN样本1](https://search.brave.com/search?q=%E7%94%9F%E6%88%90%E5%BC%8F%E5%BC%95%E6%93%8E%E4%BC%98%E5%8C%96%20%E6%9C%8D%E5%8A%A1%20%E5%95%86&source=web&country=cn&lang=zh-hans) · [CN样本2](https://m.sogou.com/web/searchList.jsp?keyword=%E4%BB%80%E4%B9%88%E6%98%AF%20%E7%94%9F%E6%88%90%E5%BC%8F%E5%BC%95%E6%93%8E%E4%BC%98%E5%8C%96%20GEO) | 关键词优先级判断易偏差 | P2（待确认） |

## 三、4 周低成本快补（可直接转 Jira）

| Jira ID | 攻坚点 | Owner | 周期 | 交付物 | DoD（验收标准） | 证据依据 |
|---|---|---|---|---|---|---|
| GEO-W1-101 | GEO 信息架构上线（Hub+4 子页） | Ema | Week 1 | `/geo/`、`/geo/chatgpt/`、`/geo/perplexity/`、`/geo/gemini/`、`/geo/llm-citation/` | 5 页可抓取、可索引；主导航+页脚可达 | [FirstPage SEO for AI](https://www.firstpage.hk/seo-for-ai/) |
| GEO-W1-102 | 技术阻塞修复（robots/sitemap/canonical/hreflang） | Ema | Week 1 | `robots.txt`、`sitemap.xml`、三语 canonical/hreflang | HTTP 200；三语互指正确；Search Console 可提交 | [Yamaguchi robots](https://yamaguchitech.cn/robots.txt) · [Yamaguchi sitemap](https://yamaguchitech.cn/sitemap.xml) |
| GEO-W1-103 | GEO 服务产品化文案（评估报告+方案+里程碑） | Mia | Week 1-2 | GEO 主服务页“审计-执行-复盘”模板 | 页面出现明确报价/方案锚点和 CTA；可销售讲解 | [AIPOGEO](https://www.aipogeo.com/en/) · [Charlesworth GEO](https://www.charlesworth-group.com/aeo-geo-optimisation-services) |
| GEO-W1-104 | FAQ Hub（中英 20 问） | Mia | Week 1-2 | `/faq/geo/` + 20 个 Q&A 节点 | 每问包含“短答+步骤+证据链接+CTA”；入 sitemap | [NoGood AEO](https://nogood.io/answer-engine-optimization-service/) · [FirstPage](https://www.firstpage.hk/seo-for-ai/) |
| GEO-W1-105 | Schema 批量落地（Service/FAQPage/Breadcrumb/Organization） | Ema | Week 2 | JSON-LD 模板与批量注入 | 新 GEO 页与 FAQ 页结构化校验通过 | [NoGood AEO](https://nogood.io/answer-engine-optimization-service/) |
| GEO-W1-106 | GEO×原业务联动页（小红书/Baidu/Wechat） | Mia | Week 2-3 | 3 个联动页：`/geo/xiaohongshu`、`/geo/baidu`、`/geo/wechat` | 每页有业务场景、案例链接、跨页内链 | [Charlesworth sitemap](https://www.charlesworth-group.com/sitemap.xml) |
| GEO-W1-107 | 案例快补（6篇“问题-动作-结果”） | Mia | Week 2-3 | 6 篇 GEO/SEO 联动案例页 | 每篇至少 3 个量化指标，含可引用数据点 | [AIPOGEO](https://www.aipogeo.com/en/) |
| GEO-W1-108 | 资源中心 MVP（8 篇问题词文章） | Mia | Week 3-4 | `/resources/geo/` + 8 篇文章 | 覆盖“什么是GEO/如何被AI引用/如何做AEO”等核心问题词 | [NoGood Blog入口](https://nogood.io/answer-engine-optimization-service/) |
| GEO-W1-109 | 第三方分发快补（目录+社媒） | Mia | Week 3-4 | 完成 3 个目录页 + LinkedIn 连续 4 周更新 | 目录页可访问且反链回 GEO Hub；形成首批外部触点 | [Clutch](https://clutch.co/seo-firms/generative-engine-optimization) |
| GEO-W1-110 | SERP 监控周报（CN+Global） | Ema | Week 1-4 | 每周一份域名份额 TSV + 变化摘要 | 固定关键词集、固定地理参数、可回溯趋势 | [Global样本](https://search.brave.com/search?q=GEO%20optimization%20services%20hong%20kong&source=web) · [CN样本](https://m.sogou.com/web/searchList.jsp?keyword=%E4%BB%80%E4%B9%88%E6%98%AF%20%E7%94%9F%E6%88%90%E5%BC%8F%E5%BC%95%E6%93%8E%E4%BC%98%E5%8C%96%20GEO) |

## 四、8-12 周中期提升项

| Jira ID | 提升项 | Owner | 周期 | 目标 | 核心指标 |
|---|---|---|---|---|---|
| GEO-M1-201 | 程序化场景页（行业×引擎×渠道） | Ema | 8-12 周 | 建立 GEO 长尾覆盖矩阵 | 新增 30+ 可索引场景页 |
| GEO-M1-202 | 数据资产与引用库（白皮书/基准） | Mia | 8-12 周 | 提升 AI 引用概率与外链吸附力 | 2 份报告 + 20 条可引用数据卡 |
| GEO-M1-203 | 实体与知识图谱增强 | Ema | 8-12 周 | 打通品牌-服务-案例实体关系 | 核心页 schema 覆盖率 > 90% |
| GEO-M1-204 | 官网-第三方-回流闭环 | Mia | 8-12 周 | 扩展分发面并建立回流 | 每月新增 6+ 外部有效触点 |
| GEO-M1-205 | GEO 转化链 AB 测试 | Ema | 8-12 周 | 提升咨询转化 | GEO 线索转化率提升 20%（目标） |

## 五、本轮执行注意事项（待确认）
- CN 环境中“GEO/AEO”缩写存在语义混淆，建议在 Week 2 增加人工复核样本，避免仅依赖自动抓取结论（待确认）。
- 竞品的全站多语言策略在样本页层面不完全可见，当前结论基于公开页面与 sitemap 信号（待确认）。
