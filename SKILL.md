---
name: typst-presentation
description: Specialized skill for creating, structuring, styling, and debugging Typst presentation slides using Touying (@preview/touying). Covers pre-flight requirements alignment (Grill-me checklist for font scale, multiline math, metadata), academic paper defenses, econometric regressions with three-line tables (booktabs), student recruitment/volunteer group presentations, clean speaker profiles, theme gotchas (footer contrast, ending slide headers), and anti-overflow slide engineering.
---

# Typst & Touying 演示文稿制作与人机协同技能

本技能专门用于指导智能体与用户协同制作出版级、学术级或严肃组织宣讲的 Typst 幻灯片（基于 Touying 框架）。

## 1. 触发场景 (When to Activate)
* 用户需要制作学术论文答辩、组会报告、开题报告演示文稿；
* 用户需要制作行政宣讲、研究生支教团招新、求职或评奖评优展示 PPT；
* 用户处理 `.typ` 演示文稿时出现 `overflow`（文字超页）、三线表格布局混乱、个人简介过于浮夸等问题。

## 2. 人机协作四步法 (Human-in-the-Loop Protocol)

```
[步骤 1: 受众与事实对齐] ──> [步骤 2: 三线表结构抽象] ──> [步骤 3: 源码生成与排版] ──> [步骤 4: 编译探针防溢出]
```

1. **步骤 1：受众与事实对齐（前置交互）**
   - 明确受众画像：学术评委（重因果推断与稳健性）还是低年级新生（重政策门槛、条件保障与真诚经历）。
   - 剔除所有浮夸词汇（如“全周期护航”、“冰山模型”），确立客观事实列表。
2. **步骤 2：三线表结构抽象**
   - 将流程图或文字罗列转化为结构化三线表（提取环节、考察维度、要点内容、权重比例）。
3. **步骤 3：模块化源码排版**
   - 严格采用通用主题脚手架（如 `university` 或 `metropolis`），设置全局 `config-page(margin: ...)`。
4. **步骤 4：编译探针防溢出检查**
   - 执行 `typst compile presentation.typ`，监听控制台输出，确保无任何 `overflow` 告警。

## 3. 标准实战脚手架库 (Ready-to-use Scaffolds)

### 脚手架 A：学术回归三线表页（经管标准）
```typst
#import "@preview/touying:0.7.4": *
#import themes.university: *

#slide(title: [基准回归结果：双向固定效应三线表])[
  #align(center)[
    #text(size: 8.5pt)[
      #table(
        columns: (2.2fr, 1.2fr, 1.2fr, 1.2fr, 1.2fr),
        stroke: none,
        table.hline(y: 0, stroke: 1.2pt + rgb("#1A365D")),
        table.header(
          [*变量 (Variable)*], [*(1) OLS*], [*(2) Firm FE*], [*(3) Year FE*], [*(4) Two-way FE*]
        ),
        table.hline(y: 1, stroke: 0.6pt + rgb("#1A365D")),
        
        [核心解释变量 $X$], [0.158\*\*\*], [0.142\*\*\*], [0.138\*\*], [#strong[0.126\*\*\*]],
        [], [(0.032)], [(0.035)], [(0.041)], [*(0.038)*],
        [控制变量], [控制], [控制], [控制], [控制],
        
        table.hline(stroke: 0.4pt + gray),
        [个体固定效应], [否], [是], [否], [是],
        [时间固定效应], [否], [否], [是], [是],
        [观测值 (N)], [12,450], [12,450], [12,450], [12,450],
        [拟合优度 ($R^2$)], [0.185], [0.242], [0.221], [0.315],
        table.hline(stroke: 1.2pt + rgb("#1A365D")),
      )
    ]
  ]
  #v(-0.3em)
  #text(size: 7.5pt, fill: rgb("#444444"))[
    *注*：括号内为在企业层级聚类的稳健标准误；\*\*\*、\*\*、\* 分别代表在 1%、5%、10% 水平上统计显著。
  ]
]
```

### 脚手架 B：政策选拔考评三线表页（研支团范式）
```typst
#slide(title: [第29届研究生支教团选拔考评体系])[
  #text(size: 13pt)[
    #table(
      columns: (1.2fr, 1.8fr, 3.2fr, 1.5fr),
      stroke: none,
      table.hline(y: 0, stroke: 1.2pt + rgb("#007D3C")),
      table.header(
        [*考评环节*], [*评估维度*], [*重点考察内容与政策变动*], [*达标权重*]
      ),
      table.hline(y: 1, stroke: 0.6pt + rgb("#007D3C")),
      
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
        - 重点向西部点位倾斜，*今年重点新增新疆喀什点位*
      ], [20%],
      
      table.hline(stroke: 1.2pt + rgb("#007D3C")),
    )
  ]
  #v(0.3em)
  #text(size: 8.5pt, fill: rgb("#333333"))[
    *核心提示*：选拔流程坚持全面考评，突出奉献精神与教学实践潜力，严禁单纯依靠应试分数一票决定。
  ]
]
```

### 脚手架 C：克制大方的图文个人简介页
```typst
#slide(title: [主讲人简介：真实经历与支教初衷])[
  #grid(
    columns: (1.2fr, 2.8fr),
    gutter: 1.5em,
    align: (center + top, left + top),
    [
      #v(0.5em)
      #rect(
        width: 100%,
        stroke: 0.8pt + rgb("#007D3C"),
        radius: 4pt,
        inset: 4pt,
        image("assets/avatar.jpg", width: 90%)
      )
      #v(0.2em)
      #text(size: 12pt, weight: "bold", fill: rgb("#007D3C"))[[主讲人姓名]] \
      #text(size: 9pt, fill: gray)[[XX学院] · 本科生]
    ],
    [
      #v(0.2em)
      #text(size: 11pt, weight: "bold", fill: rgb("#1A365D"))[学业基础与综合素养]
      #list(
        marker: [•],
        [系统掌握经济学与金融学核心课程，学业优良，科研逻辑严谨。],
        [具备扎实的数理分析与排版工程能力，注重实证规范与细节呈现。]
      )
      #v(0.2em)
      #text(size: 11pt, weight: "bold", fill: rgb("#1A365D"))[志愿服务与学生工作经验]
      #list(
        marker: [•],
        [长期投身基层公益与青年志愿服务，具备充分的团队协作与沟通韧性。],
        [积极参与学院学业辅导与朋辈帮扶，拥有面对青年群体的教学传授经验。]
      )
      #v(0.2em)
      #text(size: 11pt, weight: "bold", fill: rgb("#007D3C"))[投身第29届研支团的核心信念]
      #text(size: 9.5pt, style: "italic")[
        “以严谨的治学态度走入讲台，以朴素的奉献情怀扎根西部。”
      ]
    ]
  )
]
```

## 4. 文本密度与防溢出调参速查表

| 元素类型 | 紧凑研读档 (13.5pt) | 大屏投影档 (18pt) | 推荐行距 (leading) | 备注 |
| :--- | :--- | :--- | :--- | :--- |
| **主标题 (Title)** | `24pt ~ 28pt` | `30pt ~ 32pt` | 默认 | 封面与大标题突出加粗 |
| **页顶标题 (Header)**| `18pt ~ 20pt` | `22pt ~ 24pt` | 默认 | Touying 自动按 1.2em 匹配 |
| **区块/框体标题** | `13.5pt ~ 14.5pt` | `18pt ~ 20pt` | 默认 | 加粗主题主色，引导视线 |
| **正文正文块** | `13.5pt` | `18pt` | `0.6em ~ 0.7em` | 列表项采用 `list(marker: [•])` 统一符号 |
| **卡片内正文** | `12pt ~ 12.5pt` | `15.5pt ~ 16pt` | `0.5em ~ 0.6em` | 框体内留白，比正文微缩半档 |
| **学术回归表** | `8pt ~ 8.5pt` | `13.5pt ~ 14.5pt` | `0.4em ~ 0.5em` | 矩阵或多列三线表，防换行撕裂 |
| **Stata 代码块** | `10.5pt` | `11pt ~ 13pt` | 默认等宽 | 窄栏避免长行拆断 |
| **微缩附注 (Notes)**| `7.5pt ~ 8.5pt` | `11pt ~ 12pt` | `0.5em` | 置于底边内，字色采用中灰 (`#444444`) |

## 5. 项目启动前置问询规程 (Grill-me Checklist)

在进入幻灯片代码编写前，智能体**必须通过交互问询 (`ask_question`)** 与用户主动明确以下关键维度：

1. **展示场景与字号档位决策**：
   - **大屏投影档 (18pt 基准)**：适合教室演讲、大型 workshop、远距离观众。正文定档 18pt，所有元素等比例放大。
   - **紧凑研读档 (13.5pt 基准)**：适合导师评审、桌面电脑阅读、高信息密度学术报告。
2. **长公式折行偏好与自适应阈值**：
   - 明确遵循“基于容器物理宽度的长公式自适应折行”：双栏卡片内公式超过 35 字符或通栏公式超过 65 字符，默认采用换行与悬挂缩进（`\` + `&quad +`），杜绝越界。
3. **元数据确认 (Metadata)**：
   - 明确报告人/作者（Author）、排版贡献者（Typesetter）、讲座/机构真实名称（Institution）以及日期格式。
4. **结尾页风格偏好**：
   - **白底学术卡片型**（去顶栏，保留校徽与交流框）还是 **全屏纯色强调型**（Touying Focus-Slide 反色页）。

## 6. Touying University 主题避坑指南 (Theme Gotchas)

1. **底边栏对比度陷阱 (Footer Contrast)**：
   - `university` 模板底边栏从左至右使用 `primary`、`secondary`、`tertiary` 填充，**但文字统一硬编码为纯白 (`text(fill: white)`)**。
   - **绝对禁止将 `tertiary` 设为浅色或淡雅底衬（如 `#E8F1EB`）**，否则右侧日期与页码白底白字无法识别。
   - 正确做法：`tertiary` 必须选用中深色（如 `#2D7D4E`），确保白字对比度 $\ge 4.5:1$。
2. **结尾致谢页标题残留问题**：
   - 末尾页若直接使用普通 `#slide[...]`，会默认继承上一页的 `level: 2` 二级标题与右上角 `level: 1` 章节名。
   - **正确写法**：必须显式传递 `config: config-page(header: none)`：
     ```typst
     #slide(config: config-page(header: none))[
       #align(center + horizon)[
         #image("assets/logo.png", width: 4.5cm)
         #v(1.2em)
         #text(size: 32pt, weight: "bold", fill: primary)[谢谢大家！]
         #v(0.6em)
         #text(size: 17.5pt)[欢迎各位师生批评指正 · 交流研讨]
       ]
     ]
     ```
   - 或使用原生全屏聚焦页：`#focus-slide[...]`。

## 7. 公式折行判定准则：基于“容器宽度 × 字符长度”（Length- & Container-Aware Math Breaking）

### 7.1 核心原则：按物理长度与容器约束判定，绝不按学科/公式种类划分
折行的根本目的是**防止公式溢出容器边界或破坏版面平衡**。判定是否折行与公式属于计量经济学、统计学还是机器学习无关，唯一判定依据是：
$$\text{折行必要性} = f(\text{容器可用宽度}, \text{字号档位}, \text{公式字符/项数长度})$$

### 7.2 动态折行触发阈值速查表

| 布局场景 | 容器宽度占比 | 触发折行的字符阈值 | 触发折行的项数阈值 | 推荐折行方式 |
| :--- | :--- | :--- | :--- | :--- |
| **双栏/多栏卡片**（如 `columns: (1fr, 1fr)`，带内边距的 `#block`） | 约 $40\% \sim 48\%$ 屏宽 | **$\ge 35$ 个字符**（含符号与下标） | 右侧包含超过 **2 个带下标项**（如 $A + B + C$） | **强制折行**：每行最多保留 2 项，第二行起使用 `&quad +` 悬挂缩进 |
| **宽幅单栏居中**（整页通栏） | $80\% \sim 100\%$ 屏宽 | **$\ge 60 \sim 70$ 个字符**（18pt 档）或 **$\ge 80$ 个字符**（13.5pt 档） | 右侧加和项/多重相乘项超过 **4 项** | 拆分为 2~3 行，在主二元运算符前折断 |

### 7.3 折行断点与切分逻辑规范
1. **优先断点**：在主要二元运算符（`+`、`-`）前断开。
2. **对齐与缩进**：
   - 第一行使用 `&` 锚定在等号 `=` 右侧；
   - 第二行及后续行以 `&quad +` 或 `&quad -` 开头，形成清晰的数学悬挂对齐（Hanging Indent）。
3. **不可拆分原子原则**：
   - 严禁在小括号内部（如 `(A times B)`、`(1 + r)`）折断；
   - 严禁在上下标符号之间断开；
   - 复合变量名词（如 `"Treat"`、`"Post"`）必须保持完整性。

### 7.4 通用折行语法范例

```typst
// 范例 1：中长公式（双栏卡片内触达 35 字符阈值，折为 2 行）
$ Y_(i, t) &= alpha + beta X_(i, t) \
  &quad + gamma Z_(i, t) + epsilon_(i, t) $

// 范例 2：多项复杂方程（触达多项阈值，折为 3 行梯级结构）
$ Y_(i, t) &= beta_0 + beta_1 D_i + beta_2 T_t \
  &quad + beta_3 (D_i times T_t) \
  &quad + bold(X)'_(i, t) bold(gamma) + mu_i + theta_t + epsilon_(i, t) $

// 范例 3：大括号多分支情况（cases 内部各分支长文本折行）
$ "treat"_i = cases(
  1 &quad "if" "intensity"_i >= c,
  0 &quad "if" "intensity"_i < c,
) $
```
