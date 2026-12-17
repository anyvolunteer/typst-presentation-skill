#import "@preview/touying:0.7.4": *
#import themes.university: *

// 中山大学（SYSU）University 主题脱敏样板
// 关键避坑：tertiary 必须使用中深色（不可用浅色），以保证底边栏纯白文字对比度 >= 4.5:1

#let sysu-green = rgb("#005826")
#let sysu-green-sec = rgb("#2e7d32")
#let sysu-green-tert = rgb("#388e3c")
#let academic-navy = rgb("#1A365D")

#show: university-theme.with(
  aspect-ratio: "16-9",
  config-common(
    breakable: false,
    detect-overflow: true,
    new-section-slide-fn: none,
  ),
  config-info(
    title: [演示文稿标题 · 中大风格样板],
    subtitle: [副标题 · 学术汇报 / 经验分享],
    author: [[主讲人姓名]],
    date: [2026 年 12 月],
    institution: [中山大学 · [XX学院]],
    logo: none,
  ),
  config-colors(
    primary: sysu-green,
    secondary: sysu-green-sec,
    tertiary: sysu-green-tert,
    neutral-darkest: rgb("#212121"),
    neutral-lightest: rgb("#ffffff"),
  ),
  header-right: self => utils.display-current-heading(level: 1),
)

#set text(font: ("Microsoft YaHei", "SimSun"), size: 16pt, lang: "zh")
#set par(justify: true, leading: 0.65em)
#set list(spacing: 0.65em, marker: [•])

#title-slide()

= 样板展示

== 脚手架 A：学术实证回归三线表

#slide[
  #align(center)[
    #text(size: 11.5pt)[
      #table(
        columns: (2.2fr, 1.2fr, 1.2fr, 1.2fr, 1.2fr),
        stroke: none,
        table.hline(y: 0, stroke: 1.3pt + academic-navy),
        table.header(
          [*变量 (Variable)*], [*(1) OLS*], [*(2) Firm FE*], [*(3) Year FE*], [*(4) Two-way FE*]
        ),
        table.hline(y: 1, stroke: 0.7pt + academic-navy),
        [核心解释变量 $X$], [0.158\*\*\*], [0.142\*\*\*], [0.138\*\*], [#strong[0.126\*\*\*]],
        [], [(0.032)], [(0.035)], [(0.041)], [*(0.038)*],
        [控制变量], [控制], [控制], [控制], [控制],
        table.hline(stroke: 0.4pt + gray),
        [个体固定效应], [否], [是], [否], [是],
        [时间固定效应], [否], [否], [是], [是],
        [观测值 ($N$)], [12,450], [12,450], [12,450], [12,450],
        [拟合优度 ($R^2$)], [0.185], [0.242], [0.221], [0.315],
        table.hline(stroke: 1.3pt + academic-navy),
      )
    ]
  ]
  #v(0.2em)
  #text(size: 9.5pt, fill: rgb("#444444"))[
    *注*：括号内为在企业层级聚类的稳健标准误；\*\*\*、\*\*、\* 分别代表在 1%、5%、10% 水平上统计显著。
  ]
]

== 脚手架 B：政策与考评体系三线表

#slide[
  #text(size: 13pt)[
    #table(
      columns: (1.2fr, 1.7fr, 3.3fr, 1.3fr),
      stroke: none,
      table.hline(y: 0, stroke: 1.3pt + sysu-green),
      table.header(
        [*考评环节*], [*评估维度*], [*重点考察内容与政策变动*], [*达标权重*]
      ),
      table.hline(y: 1, stroke: 0.7pt + sysu-green),
      [资格审查], [学业与品行], [
        - 成绩要求：具备推免基本素养，#strike[前50%硬门槛已废止] \
        - 政治面貌：中共党员或共青团员，作风严谨
      ], [合格门槛],
      [笔试考查], [志愿精神与通识], [
        - 考察教育理论基础、支教情怀、应急心理反应
      ], [20%],
      [综合面试], [讲台试讲与答辩], [
        - 10 分钟试讲（重点关注课堂表达与互动） \
        - 现场情景答辩（吃苦耐劳素质、团队协同）
      ], [60%],
      [属地意向], [服务地适配度], [
        - 重点向西部点位倾斜，*重点新增代表性服务点位*
      ], [20%],
      table.hline(stroke: 1.3pt + sysu-green),
    )
  ]
  #v(0.2em)
  #text(size: 9.5pt, fill: rgb("#333333"))[
    *核心提示*：选拔流程坚持全面考评，突出奉献精神与教学实践潜力，严禁单纯依靠应试分数一票决定。
  ]
]

== 脚手架 C：克制大方的图文个人简介页

#slide[
  #grid(
    columns: (1.2fr, 2.8fr),
    gutter: 1.5em,
    align: (center + top, left + top),
    [
      #v(0.4em)
      // 实际使用时可替换为：image("assets/avatar.jpg", width: 90%)
      #rect(
        width: 85%,
        height: 4.6cm,
        stroke: 0.8pt + sysu-green,
        fill: rgb("#f4f9f4"),
        radius: 4pt,
        inset: 4pt,
        align(center + horizon)[#text(size: 11pt, fill: sysu-green)[[个人照片占位]]]
      )
      #v(0.3em)
      #text(size: 14pt, weight: "bold", fill: sysu-green)[[主讲人姓名]] \
      #text(size: 10.5pt, fill: gray)[[XX学院] · 本科生 / 研究生]
    ],
    [
      #v(0.2em)
      #text(size: 13pt, weight: "bold", fill: academic-navy)[学业基础与综合素养]
      #list(
        [系统掌握核心专业课程，学业优良，科研逻辑严谨。],
        [具备扎实的数理分析与排版工程能力，注重实证规范与细节呈现。]
      )
      #v(0.3em)
      #text(size: 13pt, weight: "bold", fill: academic-navy)[实践服务与工作经历]
      #list(
        [长期投身公益与青年志愿服务，具备良好的团队协作与沟通韧性。],
        [积极参与学院学业辅导与朋辈帮扶，拥有面向青年群体的讲台传授经验。]
      )
      #v(0.3em)
      #text(size: 13pt, weight: "bold", fill: sysu-green)[核心理念] \
      #text(size: 11.5pt, style: "italic")[
        “以严谨的治学态度走入讲台，以朴素的奉献情怀服务一线。”
      ]
    ]
  )
]

// 关键避坑：结尾致谢页显式清除 header，防止继承上一页的一/二级标题
#slide(config: config-page(header: none))[
  #align(center + horizon)[
    #text(size: 32pt, weight: "bold", fill: sysu-green)[谢谢大家！]
    #v(0.6em)
    #text(size: 18pt, fill: rgb("#333333"))[欢迎各位师生批评指正 · 交流研讨]
    #v(1em)
    #text(size: 12pt, fill: gray)[中山大学 · [XX学院] ｜ [主讲人姓名]]
  ]
]
