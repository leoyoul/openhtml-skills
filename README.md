# PPTFlow for HTML

A harnessed AI workflow for creating PPT-style presentations in HTML.

PPTFlow for HTML 是一套面向 Codex / AI coding agent 的 HTML PPT 制作 Harness。它不是一次性 PPT 生成器，也不是 HTML 模板库，而是把“从一个模糊想法到一份可预览、可交付的 HTML/PDF 演示稿”的过程拆成可复用、可检查、可逐步确认的工作流。

这套技能适合用于商务方案、项目汇报、产品介绍、技术方案、培训材料、内部提案等场景。最终产物优先是可在浏览器中预览的 HTML PPT，也可以在确认后导出为 PDF。

## 为什么需要 PPTFlow for HTML

AI Agent 一次性输出 PPT 往往不尽如人意。常见问题不是“不会写 HTML”，而是流程失控：

- 一开始没有问清楚受众、目的和边界，后面越做越偏。
- AI 直接生成整份稿子，用户只能在成品里到处改。
- 用户内心真实的想法、思考和不成熟思路没有被充分挖出来。
- 内容结构、视觉风格、素材来源、图片缺口混在一起，难以验收。
- 页面看起来完成了，但图片坏链、文字遮挡、布局溢出没有验证。
- 同一套工作流每次都要重新提醒 AI，质量不稳定。

PPTFlow for HTML 基于 Harness Engineering 的思路，把 PPT 方案制作拆成四个可确认阶段：

```text
想法 / 需求
  -> pptflow-brief   整体方案
  -> pptflow-layout  布局设计
  -> pptflow-draft   草稿 HTML
  -> pptflow-final   定稿 PDF
  -> HTML / PDF 交付物
```

每个阶段只解决当前阶段该解决的问题，并要求 AI 在关键节点和用户确认。中间大量使用 brainstorming skills，让 AI 与用户一起完成头脑风暴，把尚未成形的想法逐步整理成可落地展示的方案。

## 四个 Skill

### 1. `pptflow-brief`

第一阶段：整体方案。

这个 skill 用来把模糊需求变成清晰确认清单。AI 会持续追问演示目标、受众、核心卖点、约束、雷区、预算、交付时间等信息，直到关键问题都明确。

产物：

```text
{项目名}_brief.html
```

这个 HTML 只是阅读稿，不做视觉设计。它的作用是记录需求、边界、判断和决策，给下一阶段做输入。

适合这样调用：

```text
Use $pptflow-brief to clarify my presentation topic and create a brief confirmation HTML.
```

### 2. `pptflow-layout`

第二阶段：布局设计。

这个 skill 基于 brief 确认清单，逐页设计演示文稿结构。每页分三步确认：

```text
布局 -> 文字 -> 素材规范
```

它不会直接做视觉稿，也不会一口气生成所有页面。它的重点是把“每一页要表达什么、怎么排、需要什么素材”定清楚。

产物：

```text
{项目名}_layout.html
```

内容包括每页标题、正文要点、布局描述、ASCII 布局草图、图片 / 图标 / 图表需求。

适合这样调用：

```text
Use $pptflow-layout to turn my brief into a page-by-page presentation layout.
```

### 3. `pptflow-draft`

第三阶段：草稿 HTML。

这个 skill 基于 layout 确认文档，制作完整可预览的 HTML PPT 草稿。开始前会先确认整体视觉风格和本机素材库地址，再扫描素材、匹配图片、生成缺口素材提示词表，并实现页面。

产物：

```text
{项目名}_draft.html
assets/
```

适合这样调用：

```text
Use $pptflow-draft to create a previewable HTML PPT draft from my layout document.
```

### 4. `pptflow-final`

第四阶段：定稿 PDF。

这个 skill 只做最后交付，不重新设计结构或风格。它会根据 draft 阶段留下的缺口图片提示词表，确认本机可用的生图工具、批量生成图片、回填 HTML、验证预览，并在用户确认后导出 PDF。

产物：

```text
{项目名}_final.html
{项目名}_final.pdf
assets/
```

适合这样调用：

```text
Use $pptflow-final to generate missing images, fill them into the HTML draft, verify preview, and export PDF when confirmed.
```

## 安装

克隆仓库后运行：

```bash
./scripts/install.sh
```

默认安装到：

```bash
~/.codex/skills
```

也可以指定目标目录：

```bash
CODEX_SKILLS_DIR="$HOME/.codex/skills" ./scripts/install.sh
```

安装后重启 Codex，或刷新 skill 列表。

## 手动安装

如果不使用安装脚本，可以手动复制：

```bash
cp -R skills/pptflow-brief ~/.codex/skills/
cp -R skills/pptflow-layout ~/.codex/skills/
cp -R skills/pptflow-draft ~/.codex/skills/
cp -R skills/pptflow-final ~/.codex/skills/
```

## 校验

仓库内置基础校验：

```bash
./scripts/validate.sh
```

校验内容包括：

- 每个 skill 是否包含 `SKILL.md`。
- frontmatter 是否包含 `name` 和 `description`。
- skill 名称是否与目录名一致。
- 是否残留常见本机绝对路径、token、secret 等敏感信息。

如果本机存在 Codex 官方 `quick_validate.py`，脚本会自动调用它做额外校验。

## 仓库结构

```text
pptflow-for-html/
├── skills/
│   ├── pptflow-brief/
│   │   ├── SKILL.md
│   │   └── agents/openai.yaml
│   ├── pptflow-layout/
│   │   ├── SKILL.md
│   │   └── agents/openai.yaml
│   ├── pptflow-draft/
│   │   ├── SKILL.md
│   │   └── agents/openai.yaml
│   └── pptflow-final/
│       ├── SKILL.md
│       └── agents/openai.yaml
├── scripts/
│   ├── install.sh
│   └── validate.sh
├── LICENSE
└── README.md
```

## License

MIT
