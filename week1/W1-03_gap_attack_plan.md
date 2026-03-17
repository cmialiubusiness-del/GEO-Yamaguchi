Audience: Internal
Language: zh-CN
Last Updated: 2026-03-16
Owner: Mia

# W1-03 差距地图与 4 周攻坚计划（审阅友好版）

> 证据链接索引请查看：`week1/W1-03_evidence_reference.tsv`

## 一、目标
- 目标A：4周内上线可承接 GEO/AEO/AI 搜索优化需求的服务体系页面。
- 目标B：让 GEO 业务线与中国增长业务形成协同，而不是孤立页面。
- 目标C：交付可直接转 Jira 的任务包，带 Owner、周期、DoD、证据。

## 二、差距地图

### 差距 1：GEO 服务承接缺失（P0）
- 现状：Yamaguchi 未见独立 GEO/AEO 服务承接页。
- 影响：高意图服务词无法承接。
- 对标证据：
  - https://nogood.io/answer-engine-optimization-service/
  - https://www.omnius.so/geo-agency
  - https://www.aipogeo.com/en/

### 差距 2：抓取与索引基础薄弱（P0）
- 现状：robots 与 sitemap 返回 404（样本）。
- 影响：新页面索引反馈不稳定。
- 对标证据：
  - https://yamaguchitech.cn/robots.txt
  - https://yamaguchitech.cn/sitemap.xml

### 差距 3：可引用结构不足（P0）
- 现状：FAQ 与 schema 信号偏弱。
- 影响：AI 摘要与答案场景引用概率低。
- 对标证据：
  - https://victorious.com/services/answer-engine-optimization/
  - https://nogood.io/answer-engine-optimization-service/

### 差距 4：GEO 与中国渠道协同弱（P1）
- 现状：GEO 与 XHS/Baidu/Wechat 服务线未形成清晰联动。
- 影响：无法放大整体业务协同价值。
- 对标证据：
  - https://www.charlesworth-group.com/aeo-geo-optimisation-services
  - https://marketingtochina.com/xiaohongshu-agency-china/

### 差距 5：品牌词防混淆不足（P1）
- 现状：`YamaguchiTech GEO` 有明显非同类结果。
- 影响：品牌检索转化效率下降。
- 证据：
  - https://search.brave.com/search?q=YamaguchiTech%20GEO&source=web

### 差距 6：海外候选池覆盖不系统（P1）
- 现状：过去海外样本深度不足。
- 影响：策略更新滞后风险高。
- 证据：
  - https://concurate.com/best-generative-engine-optimization-companies-ai-visibility/

## 三、4 周快补任务（Jira 直转）

### GEO-W1-101
- Owner：Mia
- 周期：Week 1
- 任务：上线 `/geo/` 与引擎子页（chatgpt/perplexity/gemini）。
- DoD：4个页面可索引、可内链、可转化。
- 证据：
  - https://www.omnius.so/geo-agency
  - https://www.webfx.com/seo/services/ai-search-optimization/

### GEO-W1-102
- Owner：Mia
- 周期：Week 1
- 任务：修复 `robots.txt`、`sitemap.xml`、canonical。
- DoD：robots/sitemap 返回 200，站长平台可提交。
- 证据：
  - https://yamaguchitech.cn/robots.txt
  - https://yamaguchitech.cn/sitemap.xml

### GEO-W1-103
- Owner：Mia
- 周期：Week 1-2
- 任务：建立 GEO 服务页模板（服务/FAQ/案例/资源）。
- DoD：每个服务页含四大结构块。
- 证据：
  - https://nogood.io/answer-engine-optimization-service/
  - https://www.firstpage.hk/seo-for-ai/

### GEO-W1-104
- Owner：Mia
- 周期：Week 2
- 任务：20条 FAQ（中英）+ FAQPage JSON-LD。
- DoD：抽检10条可直接回答，结构化校验通过。
- 证据：
  - https://victorious.com/services/answer-engine-optimization/

### GEO-W1-105
- Owner：Mia
- 周期：Week 2
- 任务：补 6 张 GEO×中国渠道案例证据卡。
- DoD：每张含行业、问题、动作、结果与量化指标。
- 证据：
  - https://www.charlesworth-group.com/aeo-geo-optimisation-services
  - https://marketingtochina.com/xiaohongshu-agency-china/

### GEO-W1-106
- Owner：Mia
- 周期：Week 2-3
- 任务：补位引擎词内容（ChatGPT/Gemini/Perplexity）。
- DoD：3篇文章与服务页完成内链闭环。
- 证据：
  - https://www.omnius.so/geo-agency

### GEO-W1-107
- Owner：Mia
- 周期：Week 3
- 任务：上线品牌防混淆页（About YamaguchiTech GEO）。
- DoD：品牌词可召回官方说明页（待确认）。
- 证据：
  - https://search.brave.com/search?q=YamaguchiTech%20GEO&source=web

### GEO-W1-108
- Owner：Mia
- 周期：Week 3-4
- 任务：做第三方分发起步（LinkedIn + 行业目录 + PR）。
- DoD：4条分发内容 + 2个目录页，回链 GEO Hub。
- 证据：
  - https://clutch.co/seo-firms/generative-engine-optimization

### GEO-W1-109
- Owner：Mia
- 周期：Week 1-4
- 任务：建立 CN+Global SERP 监控周报。
- DoD：每周输出域名份额变化与风险预警。
- 证据：
  - https://search.brave.com/search?q=GEO%20optimization%20services%20hong%20kong&source=web
  - https://search.brave.com/search?q=生成式引擎优化+服务+商&source=web&country=cn&lang=zh-hans

### GEO-W1-110
- Owner：Mia
- 周期：Week 4
- 任务：建立 Concurate 候选池滚动复筛机制。
- DoD：17家候选至少复核10家。
- 证据：
  - https://concurate.com/best-generative-engine-optimization-companies-ai-visibility/

## 四、8-12 周中期项

### GEO-M1-201
- Owner：Mia
- 任务：行业场景页矩阵（行业×引擎×渠道）。
- KPI：新增 30+ 可索引场景页。
- 证据：https://www.webfx.com/seo/services/ai-search-optimization/

### GEO-M1-202
- Owner：Mia
- 任务：GEO 数据资产（报告 + 数据卡）。
- KPI：2 份报告 + 20 条数据卡。
- 证据：https://firstpagesage.com/generative-engine-optimization/

### GEO-M1-203
- Owner：Mia
- 任务：Service/FAQ/Article 结构化体系升级。
- KPI：核心模板页 schema 校验通过率 > 90%。
- 证据：https://victorious.com/services/answer-engine-optimization/

### GEO-M1-204
- Owner：Mia
- 任务：官网-第三方-线索回流闭环。
- KPI：每月新增 6+ 有效外部触点。
- 证据：https://nogood.io/answer-engine-optimization-service/

### GEO-M1-205
- Owner：Mia
- 任务：GEO 转化链 AB 测试。
- KPI：GEO 线索转化率目标 +20%。
- 证据：https://www.aipogeo.com/en/

## 五、待确认
- `firstpage.hk` 端点在本环境有间歇抓取波动，技术结论需人工复核。
- CN 术语词 SERP 媒体占比高，建议继续人工抽样校验。
