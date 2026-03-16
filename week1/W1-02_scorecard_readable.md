Audience: Internal
Language: zh-CN
Last Updated: 2026-03-11
Owner: Shared
Audit Datetime: 2026-03-11 16:18:57 HKT (+0800)
Source Data File: W1-02_scorecard.tsv
Record Count: 6

# W1-02_scorecard（可读版）

## 字段列表
- dimension
- score_0_100
- weight
- weighted_score
- fact_basis
- blocker_count
- confidence
- next_action

## 记录 001
- dimension:
  技术SEO
- score_0_100:
  28
- weight:
  0.20
- weighted_score:
  5.6
- fact_basis:
  robots/sitemap 404; canonical=0; hreflang=0; schema=0
- blocker_count:
  4
- confidence:
  高
- next_action:
  W1 完成 robots+sitemap+canonical+hreflang

## 记录 002
- dimension:
  页面SEO
- score_0_100:
  42
- weight:
  0.20
- weighted_score:
  8.4
- fact_basis:
  三语 metadata 唯一值=1; h1=0; alt 非空率=18.2%
- blocker_count:
  3
- confidence:
  高
- next_action:
  W2 重写三语 metadata; 补 H1; 批量修复 alt

## 记录 003
- dimension:
  收录与抓取
- score_0_100:
  22
- weight:
  0.20
- weighted_score:
  4.4
- fact_basis:
  site 查询无稳定结果; 每页仅1条站内链接
- blocker_count:
  3
- confidence:
  中
- next_action:
  W1-W3 建立抓取路径与索引提交机制

## 记录 004
- dimension:
  GEO可引用准备度
- score_0_100:
  18
- weight:
  0.20
- weighted_score:
  3.6
- fact_basis:
  结构化数据缺失; 多语言标注缺失; GEO 真值采样缺口
- blocker_count:
  4
- confidence:
  中
- next_action:
  W2 加 schema; W4 完成 GEO 真值测量

## 记录 005
- dimension:
  内容权威信号
- score_0_100:
  46
- weight:
  0.20
- weighted_score:
  9.2
- fact_basis:
  有案例与联系方式; 但外部权威引用信号弱
- blocker_count:
  2
- confidence:
  中
- next_action:
  W3-W4 增补可引用权威内容与案例结构化

## 记录 006
- dimension:
  总分(等权)
- score_0_100:
  31.2
- weight:
  1.00
- weighted_score:
  31.2
- fact_basis:
  以上五维等权平均
- blocker_count:
  N/A
- confidence:
  中
- next_action:
  先修技术阻塞项再做可见度拉升
