Audience: Internal
Language: zh-CN
Last Updated: 2026-03-12
Owner: Shared
Source Data File: W1-06_engineering_tickets.csv
Record Count: 32

# W1-06_engineering_tickets（可读版）

## 字段列表
- ticket_id
- phase
- module
- task
- hours
- dependency
- owner
- deliverable
- acceptance_criteria
- status

## 记录 001
- ticket_id:
  W1-06-01
- phase:
  需求冻结
- module:
  URL策略
- task:
  确认主域名与URL命名规范
- hours:
  2
- dependency:
  （空）
- owner:
  Mia
- deliverable:
  《URL决策记录》
- acceptance_criteria:
  评审通过并写入技术规格
- status:
  Todo

## 记录 002
- ticket_id:
  W1-06-02
- phase:
  需求冻结
- module:
  信息架构
- task:
  确认服务FAQ资源案例四大栏目路径与三语映射
- hours:
  4
- dependency:
  W1-06-01
- owner:
  Mia
- deliverable:
  《栏目与语言映射表》
- acceptance_criteria:
  覆盖根页Hub页详情页且有签字
- status:
  Todo

## 记录 003
- ticket_id:
  W1-06-03
- phase:
  开发
- module:
  canonical
- task:
  实现canonical生成与参数清洗逻辑
- hours:
  6
- dependency:
  W1-06-01
- owner:
  Mia
- deliverable:
  canonical helper
- acceptance_criteria:
  抽检20页仅1条canonical且URL正确
- status:
  Todo

## 记录 004
- ticket_id:
  W1-06-04
- phase:
  开发
- module:
  重定向
- task:
  实现历史路径到新路径与域名规范301
- hours:
  6
- dependency:
  W1-06-01
- owner:
  Mia
- deliverable:
  重定向规则配置
- acceptance_criteria:
  无循环跳转且链路长度<=1
- status:
  Todo

## 记录 005
- ticket_id:
  W1-06-05
- phase:
  开发
- module:
  hreflang
- task:
  实现三语与x-default输出及互链校验
- hours:
  7
- dependency:
  W1-06-02
- owner:
  Mia
- deliverable:
  hreflang helper
- acceptance_criteria:
  抽检20页闭环通过率100%
- status:
  Todo

## 记录 006
- ticket_id:
  W1-06-06
- phase:
  开发
- module:
  robots
- task:
  新增生产robots并隔离预发环境
- hours:
  3
- dependency:
  W1-06-01
- owner:
  Mia
- deliverable:
  robots输出逻辑
- acceptance_criteria:
  生产200且包含Sitemap行
- status:
  Todo

## 记录 007
- ticket_id:
  W1-06-07
- phase:
  需求冻结
- module:
  索引策略
- task:
  确认索引白名单黑名单路径清单
- hours:
  2
- dependency:
  W1-06-06
- owner:
  Mia
- deliverable:
  《索引策略清单》
- acceptance_criteria:
  清单与robots规则一致
- status:
  Todo

## 记录 008
- ticket_id:
  W1-06-08
- phase:
  开发
- module:
  sitemap基础
- task:
  实现sitemap index与三语基础子图
- hours:
  7
- dependency:
  W1-06-02
- owner:
  Mia
- deliverable:
  sitemap生成器
- acceptance_criteria:
  XML可解析且无404 URL
- status:
  Todo

## 记录 009
- ticket_id:
  W1-06-09
- phase:
  开发
- module:
  sitemap拆分
- task:
  实现services faq resources cases子图拆分
- hours:
  6
- dependency:
  W1-06-08
- owner:
  Mia
- deliverable:
  分栏目子sitemap
- acceptance_criteria:
  子图均可访问并被index引用
- status:
  Todo

## 记录 010
- ticket_id:
  W1-06-10
- phase:
  开发
- module:
  sitemap触发
- task:
  接入发布下线slug变更触发重建
- hours:
  5
- dependency:
  W1-06-09
- owner:
  Mia
- deliverable:
  触发任务与日志
- acceptance_criteria:
  内容变更后5分钟内sitemap更新
- status:
  Todo

## 记录 011
- ticket_id:
  W1-06-11
- phase:
  内容准备
- module:
  schema映射
- task:
  整理Organization Service FAQ Breadcrumb字段映射
- hours:
  4
- dependency:
  W1-06-02
- owner:
  Mia
- deliverable:
  《Schema字段映射表》
- acceptance_criteria:
  四类模板字段来源完整
- status:
  Todo

## 记录 012
- ticket_id:
  W1-06-12
- phase:
  开发
- module:
  schema注入
- task:
  实现四类schema注入去重与报错日志
- hours:
  8
- dependency:
  W1-06-11
- owner:
  Mia
- deliverable:
  JSON-LD工厂与注入
- acceptance_criteria:
  模板命中正确且无重复
- status:
  Todo

## 记录 013
- ticket_id:
  W1-06-13
- phase:
  需求冻结
- module:
  GA4口径
- task:
  确认对标事件字典与转化定义
- hours:
  3
- dependency:
  W1-06-11
- owner:
  Mia
- deliverable:
  《GA4事件口径表》
- acceptance_criteria:
  事件名参数口径冻结
- status:
  Todo

## 记录 014
- ticket_id:
  W1-06-14
- phase:
  开发
- module:
  GA4埋点
- task:
  实现关键事件上报与公共参数注入
- hours:
  7
- dependency:
  W1-06-13
- owner:
  Mia
- deliverable:
  GA4埋点SDK
- acceptance_criteria:
  DebugView参数完整率>=95%
- status:
  Todo

## 记录 015
- ticket_id:
  W1-06-15
- phase:
  内容建设
- module:
  FAQ Hub
- task:
  完成FAQ Hub结构与12个问题内容定稿
- hours:
  10
- dependency:
  W1-06-02
- owner:
  Mia
- deliverable:
  FAQ Hub与12题文稿
- acceptance_criteria:
  问题短答长答CTA完整
- status:
  Todo

## 记录 016
- ticket_id:
  W1-06-16
- phase:
  开发
- module:
  FAQ页面
- task:
  实现FAQ Hub与详情页模板及发布路由
- hours:
  8
- dependency:
  W1-06-15
- owner:
  Mia
- deliverable:
  FAQ页面模板与路由
- acceptance_criteria:
  12页可访问可索引并命中FAQPage
- status:
  Todo

## 记录 017
- ticket_id:
  W1-06-17
- phase:
  内容建设
- module:
  资源中心
- task:
  完成资源中心信息架构与8篇选题定稿
- hours:
  8
- dependency:
  W1-06-02
- owner:
  Mia
- deliverable:
  资源中心选题与文稿
- acceptance_criteria:
  8篇内容可发布含目标关键词
- status:
  Todo

## 记录 018
- ticket_id:
  W1-06-18
- phase:
  开发
- module:
  资源页面
- task:
  实现资源中心模板详情页与列表页
- hours:
  7
- dependency:
  W1-06-17
- owner:
  Mia
- deliverable:
  资源中心页面模板
- acceptance_criteria:
  列表与详情三语可访问
- status:
  Todo

## 记录 019
- ticket_id:
  W1-06-19
- phase:
  内容建设
- module:
  服务页拆分
- task:
  确认4条渠道服务页内容与差异化卖点
- hours:
  6
- dependency:
  W1-06-02
- owner:
  Mia
- deliverable:
  4条服务页内容包
- acceptance_criteria:
  每页包含流程案例FAQ锚点CTA
- status:
  Todo

## 记录 020
- ticket_id:
  W1-06-20
- phase:
  开发
- module:
  服务页落地
- task:
  实现4条渠道服务页路由与页面
- hours:
  7
- dependency:
  W1-06-19
- owner:
  Mia
- deliverable:
  服务页模板与路由
- acceptance_criteria:
  4页三语可访问并命中Service schema
- status:
  Todo

## 记录 021
- ticket_id:
  W1-06-21
- phase:
  内容建设
- module:
  案例模板
- task:
  完成6个案例页统一模板改写与量化字段补齐
- hours:
  8
- dependency:
  W1-06-02
- owner:
  Mia
- deliverable:
  6个案例页文稿
- acceptance_criteria:
  每页至少3个量化结果字段
- status:
  Todo

## 记录 022
- ticket_id:
  W1-06-22
- phase:
  开发
- module:
  案例结构
- task:
  实现案例模板字段渲染与结构化校验
- hours:
  5
- dependency:
  W1-06-21
- owner:
  Mia
- deliverable:
  案例模板实现
- acceptance_criteria:
  字段完整展示且可被抓取
- status:
  Todo

## 记录 023
- ticket_id:
  W1-06-23
- phase:
  需求冻结
- module:
  内链策略
- task:
  确认首页与页脚入口及关键互链规则
- hours:
  3
- dependency:
  W1-06-02
- owner:
  Mia
- deliverable:
  《内链与导航规则》
- acceptance_criteria:
  服务案例资源FAQ入口明确
- status:
  Todo

## 记录 024
- ticket_id:
  W1-06-24
- phase:
  开发
- module:
  内链落地
- task:
  实现首页页脚入口与关键页互链修复
- hours:
  5
- dependency:
  W1-06-23
- owner:
  Mia
- deliverable:
  导航与内链改造
- acceptance_criteria:
  关键页互链覆盖率>90%
- status:
  Todo

## 记录 025
- ticket_id:
  W1-06-25
- phase:
  需求冻结
- module:
  SERP周报
- task:
  确认16个核心关键词与周报口径
- hours:
  3
- dependency:
  W1-06-02
- owner:
  Mia
- deliverable:
  《SERP周报口径》
- acceptance_criteria:
  关键词清单与频次冻结
- status:
  Todo

## 记录 026
- ticket_id:
  W1-06-26
- phase:
  开发
- module:
  SERP自动化
- task:
  实现周报脚本与TSV归档流程
- hours:
  6
- dependency:
  W1-06-25
- owner:
  Mia
- deliverable:
  周报脚本与产物目录
- acceptance_criteria:
  每周自动产出且可追溯
- status:
  Todo

## 记录 027
- ticket_id:
  W1-06-27
- phase:
  测试
- module:
  QA自动化
- task:
  更新QA脚本覆盖FAQ资源服务案例检查
- hours:
  6
- dependency:
  W1-06-16|W1-06-18|W1-06-20|W1-06-22|W1-06-24
- owner:
  Mia
- deliverable:
  QA脚本与执行日志
- acceptance_criteria:
  脚本可一键输出Pass Fail
- status:
  Todo

## 记录 028
- ticket_id:
  W1-06-28
- phase:
  测试
- module:
  UAT验收
- task:
  执行UAT并确认业务与内容验收结论
- hours:
  4
- dependency:
  W1-06-27
- owner:
  Mia
- deliverable:
  UAT验收记录
- acceptance_criteria:
  关键路径全部通过且问题闭环
- status:
  Todo

## 记录 029
- ticket_id:
  W1-06-29
- phase:
  发布准备
- module:
  监控告警
- task:
  配置上线后性能转化索引告警阈值
- hours:
  4
- dependency:
  W1-06-14
- owner:
  Mia
- deliverable:
  监控面板与告警规则
- acceptance_criteria:
  告警演练5分钟内触达
- status:
  Todo

## 记录 030
- ticket_id:
  W1-06-30
- phase:
  发布准备
- module:
  回滚演练
- task:
  完成最近稳定版本回滚演练与记录
- hours:
  4
- dependency:
  W1-06-29
- owner:
  Mia
- deliverable:
  回滚演练记录
- acceptance_criteria:
  15分钟内回滚并恢复关键链路
- status:
  Todo

## 记录 031
- ticket_id:
  W1-06-31
- phase:
  上线
- module:
  发布执行
- task:
  按Runbook执行灰度与全量上线
- hours:
  3
- dependency:
  W1-06-28|W1-06-30
- owner:
  Mia
- deliverable:
  发布记录与版本标记
- acceptance_criteria:
  灰度全量检查全部通过
- status:
  Todo

## 记录 032
- ticket_id:
  W1-06-32
- phase:
  上线后
- module:
  观察复盘
- task:
  完成24小时观察归档与优化项登记
- hours:
  3
- dependency:
  W1-06-31
- owner:
  Mia
- deliverable:
  《上线观察与复盘》
- acceptance_criteria:
  复盘含指标趋势异常与行动项
- status:
  Todo
