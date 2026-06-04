# OpenHTML Skills

OpenHTML Skills 是一组面向 Codex 的演示文稿制作工作流技能，把一次 HTML 演示稿拆成四个阶段：

1. `openhtml-brainstorm`：结构化追问，产出头脑风暴确认清单。
2. `openhtml-structure`：逐页确认布局、文字和素材规范。
3. `openhtml-wireframe`：基于结构稿制作可预览 HTML 视觉稿。
4. `openhtml-export`：生成缺口图片、回填 HTML，并按确认导出 PDF。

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

## 使用

按阶段显式调用：

```text
Use $openhtml-brainstorm to clarify my presentation topic and create a brainstorm confirmation HTML.
Use $openhtml-structure to turn my brainstorm confirmation into a page-by-page presentation structure.
Use $openhtml-wireframe to create a complete previewable HTML visual draft from my structure document.
Use $openhtml-export to generate missing images, fill them into the HTML draft, verify preview, and export PDF when confirmed.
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
│   ├── openhtml-structure/
│   ├── openhtml-wireframe/
│   └── openhtml-export/
├── scripts/
│   ├── install.sh
│   └── validate.sh
├── LICENSE
└── README.md
```

## 发布到 GitHub

```bash
cd openhtml-skills
git init
git add .
git commit -m "Initial OpenHTML skills release"
gh repo create openhtml-skills --public --source=. --remote=origin --push
```

如果没有安装或登录 GitHub CLI，也可以在 GitHub 创建空仓库后执行：

```bash
git remote add origin git@github.com:<your-name>/openhtml-skills.git
git branch -M main
git push -u origin main
```

## License

MIT
