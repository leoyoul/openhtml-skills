# OpenHTML Skills

OpenHTML Skills 是一组面向 Codex / AI coding agent 的演示文稿制作技能。它的目标不是再做一个 PPT 模板库，而是把“从一个模糊想法到一份可预览、可交付的 HTML 演示稿”的过程，拆成可复用、可检查、可逐步确认的工作流。

这套技能适合用于商务方案、项目汇报、产品介绍、技术方案、培训材料、内部提案等场景。最终产物优先是可在浏览器中预览的 HTML 演示稿，也可以在确认后导出为 PDF。

## 为什么需要 OpenHTML Skills

用 AI 做演示稿时，常见问题不是“不会写 HTML”，而是流程失控：

- 一开始没有问清楚受众、目的和边界，后面越做越偏。
- AI 直接生成整份稿子，用户只能在成品里到处改。
- 内容结构、视觉风格、素材来源、图片缺口混在一起，难以验收。
- 页面看起来完成了，但图片坏链、文字遮挡、布局溢出没有验证。
- 同一套工作流每次都要重新提醒 AI，质量不稳定。

OpenHTML Skills 解决的是这些流程问题。它把一次演示稿制作拆成四个阶段，每个阶段只解决当前阶段该解决的问题，并要求 AI 在关键节点和用户确认。

```text
想法 / 需求
  -> openhtml-brainstorm
  -> openhtml-structure
  -> openhtml-wireframe
  -> openhtml-export
  -> HTML / PDF 交付物
```

## 这套技能用来干什么

OpenHTML Skills 让 AI 执行一套标准化的演示稿生产流程：

1. 先把需求问清楚，而不是直接写稿。
2. 再把每一页要讲什么、怎么布局、需要什么素材定下来。
3. 然后把结构稿实现成完整 HTML 视觉稿。
4. 最后补齐缺口图片、回填资源、验证预览，并按需导出 PDF。

它特别适合“AI 和人一起做方案”的场景。用户负责判断方向、边界和取舍；AI 负责追问、整理、实现、检查和交付。

## 四个 Skill

### 1. `openhtml-brainstorm`

第一阶段：头脑风暴。

这个 skill 用来把模糊需求变成清晰确认清单。AI 会持续追问演示目标、受众、核心卖点、约束、雷区、预算、交付时间等信息，直到关键问题都明确。

产物：

```text
{项目名}_brainstorm.html
```

这个 HTML 只是阅读稿，不做视觉设计。它的作用是记录需求和决策，给下一阶段做输入。

适合这样调用：

```text
Use $openhtml-brainstorm to clarify my presentation topic and create a brainstorm confirmation HTML.
```

### 2. `openhtml-structure`

第二阶段：结构设计。

这个 skill 基于 brainstorm 确认清单，逐页设计演示文稿结构。每页分三步确认：

```text
布局 -> 文字 -> 素材规范
```

它不会直接做视觉稿，也不会一口气生成所有页面。它的重点是把“每一页要表达什么”定清楚。

产物：

```text
{项目名}_structure.html
```

内容包括每页标题、正文要点、布局描述、ASCII 布局草图、图片 / 图标 / 图表需求。

适合这样调用：

```text
Use $openhtml-structure to turn my brainstorm confirmation into a page-by-page presentation structure.
```

### 3. `openhtml-wireframe`

第三阶段：HTML 视觉稿。

这个 skill 基于 structure 确认文档，制作完整可预览的 HTML 稿件。开始前会先确认整体视觉风格和本机素材库地址，再扫描素材、匹配图片、生成缺口素材提示词表，并实现页面。

这一阶段会处理：

- 页面视觉风格
- 配色、字体、间距、卡片和网格
- 导航栏和页面跳转
- 图片、图标、图表
- 素材库匹配
- 未匹配素材的 AI 生图提示词
- 本地预览验证

产物：

```text
{项目名}_wireframe.html
assets/
```

适合这样调用：

```text
Use $openhtml-wireframe to create a complete previewable HTML visual draft from my structure document.
```

### 4. `openhtml-export`

第四阶段：最终交付。

这个 skill 只做最后交付，不重新设计结构或风格。它会根据 wireframe 阶段留下的缺口图片提示词表，确认本机可用的生图工具、批量生成图片、回填 HTML、验证预览，并在用户确认后导出 PDF。

它会检查：

- 图片是否生成成功。
- HTML 是否引用新图片。
- 是否有坏图。
- 是否有布局溢出。
- 文字是否被图片遮挡。
- 本地预览是否可访问。
- PDF 页数是否与 HTML 页面数一致。

产物：

```text
{项目名}_final.html
{项目名}_final.pdf
assets/
```

适合这样调用：

```text
Use $openhtml-export to generate missing images, fill them into the HTML draft, verify preview, and export PDF when confirmed.
```

## 完整工作流示例

假设你要做一份产品方案演示稿，可以按下面顺序使用：

```text
Use $openhtml-brainstorm. I need to prepare a product proposal presentation. Help me clarify the audience, purpose, constraints, and key message.
```

确认 brainstorm 文档后：

```text
Use $openhtml-structure. Read the brainstorm HTML and design the presentation structure page by page.
```

确认 structure 文档后：

```text
Use $openhtml-wireframe. Read the structure HTML, confirm the visual style and asset library, then create a previewable HTML draft.
```

确认 HTML 视觉稿后：

```text
Use $openhtml-export. Generate missing images, fill them into the HTML, verify the preview, and export PDF after I confirm.
```

## 适合谁用

适合：

- 经常用 AI 做方案、汇报、产品介绍的人。
- 希望把 HTML 当成演示稿交付格式的人。
- 希望 AI 在做视觉稿前先问清楚需求的人。
- 希望团队内部复用同一套方案制作流程的人。
- 希望把演示稿制作流程开源、共享、迭代的人。

不适合：

- 只想下载一个现成 PPT 模板的人。
- 不需要任何需求确认、只想一次性生成成品的人。
- 必须使用 PowerPoint 原生动画和复杂母版的人。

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
cp -R skills/openhtml-brainstorm ~/.codex/skills/
cp -R skills/openhtml-structure ~/.codex/skills/
cp -R skills/openhtml-wireframe ~/.codex/skills/
cp -R skills/openhtml-export ~/.codex/skills/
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
openhtml-skills/
├── skills/
│   ├── openhtml-brainstorm/
│   │   ├── SKILL.md
│   │   └── agents/openai.yaml
│   ├── openhtml-structure/
│   │   ├── SKILL.md
│   │   └── agents/openai.yaml
│   ├── openhtml-wireframe/
│   │   ├── SKILL.md
│   │   └── agents/openai.yaml
│   └── openhtml-export/
│       ├── SKILL.md
│       └── agents/openai.yaml
├── scripts/
│   ├── install.sh
│   └── validate.sh
├── LICENSE
└── README.md
```

## 和普通 HTML 模板的区别

OpenHTML Skills 不是模板集合。它更像一套“AI 执行规程”。

普通模板通常解决的是：

```text
页面长什么样
```

OpenHTML Skills 解决的是：

```text
AI 应该如何和用户一起把演示稿做对
```

也就是说，它关注的是需求澄清、阶段边界、用户确认、素材策略、预览验证和最终交付，而不是只提供一套固定 UI。

## 面向内部社区和自动安装

如果你想在公司内部做一个 skill 社区，可以把本仓库作为一个 skill 包发布。建议同时提供机器可读的 manifest，例如：

```json
{
  "name": "openhtml-skills",
  "version": "0.1.0",
  "description": "Four-stage OpenHTML presentation workflow skills for Codex.",
  "download_url": "https://example.com/packages/openhtml-skills-v0.1.0.zip",
  "skills": [
    "openhtml-brainstorm",
    "openhtml-structure",
    "openhtml-wireframe",
    "openhtml-export"
  ]
}
```

这样内部 CLI 或 MCP server 可以提供：

```text
skills.search
skills.get_manifest
skills.install
skills.update
```

AI agent 就可以通过 CLI / MCP 搜索、下载并安装这些 skills，而不是从论坛帖子里解析附件。

## 发布到 GitHub

如果使用 GitHub CLI：

```bash
cd openhtml-skills
git init
git add .
git commit -m "Initial OpenHTML skills release"
gh repo create openhtml-skills --public --source=. --remote=origin --push
```

如果没有安装或登录 GitHub CLI，可以在 GitHub 创建空仓库后执行：

```bash
git remote add origin git@github.com:<your-name>/openhtml-skills.git
git branch -M main
git push -u origin main
```

## 创建 Release 包

可以把仓库打成 zip 后发布到 GitHub Releases：

```bash
zip -r -X openhtml-skills-v0.1.0.zip . -x './.git/*' './*.zip'
```

如果使用 GitHub CLI：

```bash
gh release create v0.1.0 openhtml-skills-v0.1.0.zip \
  --title "OpenHTML Skills v0.1.0" \
  --notes "Initial release with four OpenHTML workflow skills."
```

## License

MIT
