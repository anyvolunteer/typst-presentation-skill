# Typst Presentation Skill（中山大学 `university` 风格与完整知识沉淀）

一套面向 **Typst + Touying** 的演示文稿制作与人机协作规范仓库，沉淀自中山大学（SYSU）经管学术汇报与严肃宣讲实战经验。仓库包含可直接加载的 Agent Skill、全局护栏规则、方法论复盘手册、脱敏后开箱即用的中大绿 `university` 主题样板，以及 **Typst 带顶部导航栏（Top Navigation Bar / Mini-Slides）模板选型指南**。

---

## 目录结构

```text
typst-presentation-skill/
├── README.md                              # 本说明文档与顶部导航栏模板选型指南
├── SKILL.md                               # 核心 Agent Skill（四步法、三大脚手架、调参表、公式折行与避坑）
├── rules/
│   └── typst-presentation-guardrails.md   # 生成边界与强约束护栏规则
├── docs/
│   └── typst_presentation_manual.md       # 方法论复盘手册（演进脉络、痛点分析与协作协议）
└── template/
    └── main.typ                           # 中大绿 Touying University 主题脱敏样板（可直接编译）
```

---

## 一、核心知识沉淀概览

### 1. 人机协作四步法（Human-in-the-Loop）
1. **受众与事实对齐（前置 Grill-me）**：在写 `.typ` 源码前，先锁定受众画像（学术评委 vs 低年级本科生）、正文字号档位（紧凑研读档 `13.5pt` vs 大屏投影档 `18pt`）、真实元数据与结尾页风格，**严禁使用浮夸修辞**。
2. **三线表结构抽象**：无论是计量回归结果还是政策选拔流程，统一抽象为严谨的 **Booktabs 三线表**（顶/底线 `1.2pt~1.5pt`，表头分隔线 `0.6pt~0.8pt`，不加竖线，底部附微缩注释）。
3. **模块化源码排版**：采用中大绿配色（`#005826` / `#2e7d32` / `#388e3c`）与三大标准脚手架（学术回归表 / 政策选拔表 / 克制图文个人简介页），并按“容器宽度 × 字符长度”动态对长公式执行 `&quad +` 悬挂折行。
4. **编译探针防溢出**：开启 `detect-overflow: true` 并运行 `typst compile`，出现任何 `overflow` 告警均视为未完成。

### 2. `touying` `university` 主题两大避坑经验
* **底边栏对比度陷阱（Footer Contrast）**：`university` 主题底边栏左、中、右三块分别使用 `primary`、`secondary`、`tertiary` 填充，但文字统一硬编码为纯白。**绝对禁止将 `tertiary` 设为浅色或淡雅底衬（如 `#E8F1EB`）**，否则右侧日期与页码白底白字无法识别；必须使用中深色（如 `#2D7D4E` / `#388e3c`）以保证对比度 $\ge 4.5:1$。
* **结尾致谢页标题残留**：末尾致谢页若直接使用 `#slide[...]`，会默认继承上一页的二级标题与右上角一级章节名。正确写法是显式传入 `config: config-page(header: none)`，或使用原生 `#focus-slide[...]`。

---

## 二、Typst 带顶部导航栏（Top Navigation Bar）的优质模板推荐

`themes.university` 默认顶部只显示**当前所在的一级章节与二级页面标题**，没有 Beamer 风格的全局章节横条或迷你圆点（mini-slides）。如果需要更直观的全局顶部进度/导航栏，可按以下方案选型：

### 1. Touying 官方内置主题（最易与现有模板无缝迁移）

| 主题名称 | 顶部导航样式 | 适用场景与特点 |
| :--- | :--- | :--- |
| **`dewdrop`** | **经典 Beamer 顶部章节 + 迷你圆点（`navigation: "mini-slides"`）** | **最推荐的全局导航方案**。顶部自动渲染所有一级章节名及对应的幻灯片小圆点，结构进度一目了然，适合长篇学术答辩与组会。 |
| **`stargazer`** | **横向章节导航条（`self.store.navigation`）** | 基于 `components.simple-navigation` 等构建顶部结构化导航条，高亮当前所在章节，学术感强且纵向空间紧凑。 |
| **`metropolis`** | **极简单行顶栏 + 可选细进度条** | 灵感源自 LaTeX Beamer Metropolis，顶栏简洁展示当前章节/标题，适合高信息密度内容。 |
| **`university`** | **当前章节/页标题双栏顶栏 + 三色底栏** | 本仓库样板所用主题，稳重传统；如需全局章节导航条，可通过自定义 `header` 组合 `components.simple-navigation` 扩展。 |

`dewdrop` 开启顶部 mini-slides 导航栏示例：

```typst
#import "@preview/touying:0.7.4": *
#import themes.dewdrop: *

#show: dewdrop-theme.with(
  aspect-ratio: "16-9",
  navigation: "mini-slides",
  config-info(
    title: [Presentation Title],
    author: [[Author Name]],
    institution: [中山大学],
  ),
)
```

### 2. Typst Universe 上的高校 / 社区带顶部导航栏模板

| 包名与版本 | 说明与特点 | 参考价值 |
| :--- | :--- | :--- |
| **`@preview/modern-sysu-touying:0.1.0`** | 中山大学幻灯片 Typst 模板（[sysu/modern-sysu-touying](https://github.com/sysu/modern-sysu-touying)） | 可直接参考其中大校徽、标准色与页眉结构封装。 |
| **`@preview/shuimu-touying:0.4.1`** | 清华“水木”风格 Beamer 模板（[JSB-Unscarred/shuimu-touying](https://github.com/JSB-Unscarred/shuimu-touying)） | 典型 Beamer 顶部章节列表 + 圆点指示器（outline dots），更换配色即可参考迁移为中大绿版。 |
| **`@preview/clear-tub:0.2.0`** | 柏林工业大学风格学术模板（基于 Touying） | 内置顶部 mini-slides 导航栏的标杆工程模板。 |
| **`@preview/touying-flow:1.2.0`** / **`@preview/touying-buaa:0.2.0`** / **`@preview/touying-simpl-sjtu:0.1.0`** | 动效增强与国内高校 Touying 模板系列 | 适合对照参考中文排版字体搭配与高校顶栏设计细节。 |

### 3. 非 Touying 的轻量导航方案

* **`@preview/diatypst:0.9.3`**：开箱即用的轻量幻灯片包，自带简约 Beamer 风格顶部/边缘圆点进度指示与页眉，语法轻量。
* **`@preview/navigator:0.1.7`**：独立导航组件库（提供 `render-miniframes` 等能力），可在 Polylux、Typslides 或自定义模板中嵌入类似 Beamer 的顶部进度点导航条。

---

## 三、快速使用

### 1. 编译本地中大风格样板

确保已安装 Typst CLI（推荐 `0.15+`）：

```bash
typst compile template/main.typ
```

如需在个人简介页插入真实头像，将图片放入 `template/assets/avatar.jpg`，并把 `template/main.typ` 中的头像占位 `#rect(...)` 替换为 `image("assets/avatar.jpg", width: 90%)` 即可。

### 2. 作为 Agent Skill 使用

将仓库中的 `SKILL.md` 复制或链接到你的 Agent Skills 目录（例如 `~/.gemini/config/skills/typst-presentation/SKILL.md` 或 `~/.agents/skills/typst-presentation/SKILL.md`），并按需将 `rules/typst-presentation-guardrails.md` 加入规则目录。
