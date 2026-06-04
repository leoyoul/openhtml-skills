---
name: openhtml-wireframe
description: OpenHTML演示文稿制作第三阶段：基于structure确认文档，先用一问一答确认整体视觉风格与本机素材库地址，再从素材库选择真实图片/图标填充；未找到素材的图片统一生成适配当前风格的AI提示词表，生成可预览HTML视觉稿并验证，最后引导进入openhtml-export。
---

# openhtml-wireframe — 完整HTML稿件制作阶段

基于openhtml-structure的确认文档，从素材库选择真实图片/图标填充，生成完整HTML稿件。

## 核心理念

**完整视觉稿**：本阶段输出的是完整可预览的HTML视觉稿，包含所有视觉元素，并作为后续openhtml-export的输入。
**风格先确认**：动手前必须先通过类似brainstorm的一问一答方式确定整体风格，不得默认套用旧风格。
**素材库先确认**：每次开始都必须问清楚本机现有素材库地址；只问一次素材库路径，不要逐张图片打断用户。
**素材库优先**：优先从素材库选择真实图片/图标，其次使用AI生图。
**缺口集中处理**：没有找到素材的图片，统一生成适配当前风格的AI提示词表，供后续生成或进入openhtml-export使用。
**一站式实现**：包含功能交互、卡片布局、配色配图、风格纹理、图标图片图表。
**自我验证**：每次修改后必须先测试验证通过，才能告知用户。
**流程移交**：wireframe验收通过后，引导用户进入openhtml-export流程。

---

## 强制开场确认流程

在读取并修改HTML前，必须先完成两类确认；除非用户在本轮已经明确给出答案，否则不要直接动手。

### 1. 整体风格一问一答

用类似brainstorm的方式一次只问1-3个关键问题，先锁定整体视觉方向。至少确认：

- 主风格：如 Apple风格、政府汇报风、深海蓝科技风、文化文旅风、保险金融风等。
- 视觉气质：简洁克制 / 科技感 / 正式稳重 / 温润文化 / 高端商务。
- 图片风格：真实摄影 / AI写实 / 产品图 / 3D渲染 / 信息图。
- 图标规范：纯色底、固定圆角、线性图标、实心图标等。

确认后输出一句简短风格基准，例如：

> 已确认整体风格：Apple风格，白色与浅灰为主，苹果蓝强调，图标采用纯色底+8px固定圆角，图片以真实/写实风格为主。

### 2. 本机素材库地址确认

每次都要问清楚本机现有素材库地址，即使历史任务曾使用过某个路径。可给出历史路径作为参考，但必须让用户确认或提供当前路径。

推荐问法：

> 请确认本次使用的本机素材库地址。可以沿用上次路径，也可以提供新路径；我只会在开工前统一确认一次，不会逐张图片打断。

确认后再扫描素材库，建立“页面需求 → 已找到素材 → 缺口素材”的映射。

---

## 设计规范参考（Apple风格）

以下仅为用户确认选择Apple风格时的参考令牌；若用户确认其他风格，应按已确认风格重设配色、图标、图片和版式规则。

### 设计令牌

```css
:root {
  --primary: #0071E3;        /* 主色-苹果蓝 */
  --secondary: #34C759;       /* 辅助色-绿色 */
  --accent: #FF9500;          /* 强调色-橙色 */
  --background: #FFFFFF;       /* 背景色 */
  --card-bg: #F5F5F7;         /* 卡片背景-浅灰 */
  --text: #1D1D1F;            /* 主文字色 */
  --text-secondary: #86868B;   /* 次要文字色 */
  --border: rgba(0,0,0,0.1); /* 边框色 */
  --radius-sm: 8px;           /* 小圆角 */
  --radius-md: 12px;          /* 中圆角 */
  --radius-lg: 20px;          /* 大圆角 */
}
```

### 字体

```css
html {
  font-family: -apple-system, BlinkMacSystemFont, "SF Pro Text", "SF Pro Display", "PingFang SC", "Microsoft YaHei", sans-serif;
  scroll-behavior: smooth;
}
```

---

## 前置条件

- openhtml-structure输出的HTML确认文档
- 已通过一问一答确认本次整体视觉风格
- 已确认本次本机素材库地址
- 已完成素材匹配清单；未匹配素材需进入AI提示词表

用户明确要求使用 `openhtml-wireframe`、继续 OpenHTML 第三阶段、或提供 structure 确认文档并要求生成完整 HTML 稿件时触发。如前置信息不足，提示用户先完成前两阶段。

---

## 整体工作流

```
[读取structure确认文档]
→ [一问一答确认整体风格]
→ [确认本机素材库地址]
→ [扫描素材库并建立素材映射]
→ [输出未找到素材的AI提示词表]
→ [逐页生成完整HTML视觉稿]
→ [本地预览验证并修复]
→ [验证通过后引导进入openhtml-export]
```

### 素材匹配工作法

1. 先整体扫描素材库目录与文件名，按页面主题、行业、设备、场景、品牌、图标等维度匹配。
2. 对匹配度高的素材直接使用，并在内部记录来源路径。
3. 对没有找到的图片，不要逐张询问用户；统一生成AI提示词表。
4. AI提示词必须继承已确认的整体风格、配色、图标规范和页面语气。
5. 如需要实际生成图片，再调用用户指定或可用的图片生成工具；否则将提示词表作为wireframe交付附录并移交openhtml-export。

---

## 导航栏规范

### 固定顶部导航

```css
.tab-bar {
  position: fixed; top: 0; left: 0; right: 0; height: 52px;
  background: rgba(255,255,255,0.8);
  backdrop-filter: saturate(180%) blur(20px);
  border-bottom: 1px solid var(--border);
  display: flex; align-items: center;
  padding: 0 32px; z-index: 1000; gap: 24px;
}
.tab-title { font-size: 18px; font-weight: 600; color: var(--text); white-space: nowrap; }
.tab-list { display: flex; gap: 4px; flex: 1; overflow-x: auto; scrollbar-width: none; }
.tab-list::-webkit-scrollbar { display: none; }
.tab-btn { padding: 8px 16px; background: transparent; border: none; color: var(--text-secondary); font-size: 14px; cursor: pointer; border-radius: var(--radius-sm); transition: all 0.2s; white-space: nowrap; font-weight: 500; }
.tab-btn:hover { background: rgba(0,0,0,0.05); color: var(--text); }
.tab-btn.active { background: var(--primary); color: white; }
.tab-indicator { font-size: 14px; color: var(--text-secondary); white-space: nowrap; font-weight: 500; }
.tab-indicator .current { color: var(--primary); font-weight: 600; }
```

### 标签自动滚动（关键！）

```javascript
// 滚动监听更新标签
function updateActiveTab() {
  // ... 更新active class的逻辑 ...

  // 自动滚动当前标签到可视区域（保证标签多时也能看到高亮）
  const activeBtn = document.querySelector('.tab-btn.active');
  if (activeBtn) {
    activeBtn.scrollIntoView({ behavior: 'smooth', block: 'nearest', inline: 'center' });
  }
}
```

---

## 网格布局原则

### 通用网格模板

```css
/* 2x2网格 */
.grid-2x2 { display: grid; grid-template-columns: repeat(2, 1fr); gap: 32px; }

/* 3列网格 */
.grid-3col { display: grid; grid-template-columns: repeat(3, 1fr); gap: 24px; }

/* 4列网格 */
.grid-4col { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; }
```

### 网格布局黄金法则

1. **等列布局**：始终使用 `repeat(n, 1fr)` 确保列宽相等
2. **统一间距**：使用 `gap` 而不是单独设置 margin
3. **卡片等高**：父容器使用 `align-items: stretch`（默认）
4. **强制等宽**：卡片设置 `width: 100%; box-sizing: border-box;`
5. **最小高度**：统一设置 `min-height` 而不是固定 `height`

### 2x2页面布局示例（P16公司背书页）

```css
#p16 .endorse-grid {
  display: grid;
  grid-template-columns: repeat(2, 1fr);
  grid-template-rows: auto auto;
  gap: 16px;
  flex: 1;
  align-content: start;
}
#p16 .endorse-card {
  padding: 14px;
}
#p16 .endorse-card h3 {
  font-size: 13px;
  font-weight: 600;
  margin-bottom: 8px;
  color: var(--text);
  border-bottom: 1px solid var(--border);
  padding-bottom: 5px;
}
```

---

## 卡片对齐规范

### 问题根因

网格布局中卡片大小不一致的常见原因：
- 文字长度不同导致flex内容撑开高度不一致
- 缺少 `box-sizing: border-box`
- 使用 `height` 而不是 `min-height`

### 解决方案

```css
/* 错误示例 */
.card { height: 100px; } /* 固定高度会溢出 */

/* 正确示例 */
.card {
  min-height: 80px;           /* 最小高度保证视觉一致 */
  width: 100%;               /* 强制等宽 */
  box-sizing: border-box;      /* padding不影响宽度 */
  display: flex;
  flex-direction: column;
  align-items: center;         /* 内容居中 */
  justify-content: center;      /* 垂直居中 */
  padding: 12px;               /* 统一内边距 */
}
```

### 网格卡片统一样式

```css
.expert-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 8px;
}
.expert-card {
  background: white;
  border-radius: var(--radius-sm);
  padding: 10px;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  text-align: center;
  box-shadow: 0 1px 4px rgba(0,0,0,0.08);
  min-height: 70px;
  width: 100%;
  box-sizing: border-box;
}
```

---

## 图片处理规范

### 图片类型与适配方式

| 类型 | object-fit | 用途 | 示例 |
|------|------------|------|------|
| 背景图 | cover | 全屏背景、荣誉墙 | 填充整个容器 |
| 产品图 | contain | 硬件设备、产品展示 | 保持比例，显示完整 |
| 手机截图 | cover | 手机mockup | aspect-ratio: 9/16 |
| 场景图 | cover | 案例配图 | 填充卡片 |

### 规范代码

```css
/* 封面/全屏背景图 */
.img-cover {
  object-fit: cover;
  width: 100%;
  height: 100%;
}

/* 产品/设备图 - 保持比例 */
.img-contain {
  object-fit: contain;
  width: 100%;
  height: 100%;
}

/* 手机mockup - 保持比例 */
.mobile-img {
  width: 100%;
  height: auto;
  aspect-ratio: 9/16;
  object-fit: cover;
  border-radius: var(--radius-lg);
}

/* 产品展示网格 */
.product-showcase {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 8px;
}
.product-item img {
  width: 100%;
  height: 60px;  /* 可调整高度 */
  object-fit: contain;
  border-radius: 4px;
}
```

### 图片不遮挡原则

- 文字和图片分区显示，不重叠
- 使用网格布局确保对齐
- 背景图使用渐变overlay保证文字可读性

---

## 全屏页面布局（封面/结尾/未来展望）

### 结构

```css
.slide-cover {
  padding: 0;
  justify-content: center;
  align-items: center;
  text-align: center;
  position: relative;
  overflow: hidden;
}
.cover-bg {
  position: absolute;
  top: 0; left: 0; right: 0; bottom: 0;
  background-size: cover;
  background-position: center;
  opacity: 0.95;
}
.cover-overlay {
  position: absolute;
  top: 0; left: 0; right: 0; bottom: 0;
  background: linear-gradient(180deg, rgba(0,0,0,0.3) 0%, rgba(0,0,0,0.6) 100%);
}
.content-wrapper {
  position: relative;
  z-index: 1;
  padding: 80px 64px;
}
```

### 文字颜色注意

在有overlay的页面上：
- 如果overlay是深色，标题必须是白色
- 使用 `color: white` 或继承父级颜色

---

## 关键词高亮规范

### highlight类

```css
.highlight {
  background: var(--primary);
  color: white;
  padding: 2px 8px;
  border-radius: 4px;
}
```

### 白色背景页面的高亮

```css
/* 浅色背景下使用 */
.highlight {
  background: var(--primary);
  color: white;
  padding: 4px 12px;
  border-radius: 6px;
}
```

---

## 图表规范

### Chart.js雷达图

```javascript
const radarCtx = document.getElementById('radarChart');
if (radarCtx) {
  new Chart(radarCtx, {
    type: 'radar',
    data: {
      labels: ['观察', '分析', '记忆', '告警', '回溯', '复盘'],
      datasets: [
        { label: 'Mubi AI', data: [85, 70, 90, 88, 92, 78], borderColor: '#0066FF', backgroundColor: 'rgba(0, 102, 255, 0.2)', borderWidth: 2, pointBackgroundColor: '#0066FF', pointRadius: 4 },
        { label: '人类', data: [40, 80, 25, 45, 30, 60], borderColor: '#00D4AA', backgroundColor: 'rgba(0, 212, 170, 0.1)', borderWidth: 2, pointBackgroundColor: '#00D4AA', pointRadius: 4 }
      ]
    },
    options: {
      responsive: true, maintainAspectRatio: true,
      scales: {
        r: {
          beginAtZero: true, max: 100,
          ticks: { stepSize: 25, color: '#86868B', backdropColor: 'transparent', font: { size: 10 } },
          grid: { color: 'rgba(0,0,0,0.15)' },
          angleLines: { color: 'rgba(0,0,0,0.1)' },
          pointLabels: { color: '#1D1D1F', font: { size: 13, weight: '500' } }
        }
      },
      plugins: { legend: { position: 'bottom', labels: { color: '#1D1D1F', padding: 16, font: { size: 12 } } } }
    }
  });
}
```

### 折线图（案例页）

```javascript
// 数据要看起来真实，不要完全线性
const days = Array.from({length: 30}, (_, i) => `Day${i+1}`);
new Chart(ctx, {
  type: 'line',
  data: {
    labels: days,
    datasets: [
      { label: '离岗检测', data: [2,1,3,0,2,1,0,2,1,3,0,1,2,0,1,0,2,1,0,1,2,0,1,2,0,1,0,2,1,0], borderColor: '#0066FF', tension: 0.4 },
      // ...更多数据集
    ]
  },
  options: {
    responsive: true, maintainAspectRatio: false,
    plugins: { legend: { position: 'bottom', labels: { color: '#A0A8C0' } } },
    scales: {
      x: { ticks: { color: '#A0A8C0', maxTicksLimit: 5 }, grid: { color: 'rgba(255,255,255,0.05)' } },
      y: { ticks: { color: '#A0A8C0' }, grid: { color: 'rgba(255,255,255,0.05)' } }
    }
  }
});
```

---

## 幻灯片滚动规范

```css
.slides-container {
  scroll-snap-type: y mandatory;
  overflow-y: auto;
  height: 100vh;
}
.slide {
  min-height: 100vh;
  scroll-snap-align: start;
  padding: 76px 80px 60px;
  display: flex;
  flex-direction: column;
  position: relative;
}
```

---

## 案例页布局（P10-P12）

```css
.case-page .case-header {
  text-align: center;
  margin-bottom: 28px;
}
.case-page .case-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 20px;
  margin-bottom: 24px;
}
.scene-card {
  border-radius: var(--radius-md);
  overflow: hidden;
  position: relative;
}
.scene-card img {
  width: 100%;
  height: 180px;
  object-fit: cover;
}
.scene-label {
  position: absolute;
  bottom: 0;
  left: 0;
  right: 0;
  background: rgba(0,0,0,0.6);
  color: white;
  padding: 8px;
  text-align: center;
  font-size: 14px;
}
.case-content {
  display: grid;
  grid-template-columns: 1fr 1.5fr;
  gap: 24px;
}
```

---

## 移动端页面布局（P14）

### 正确结构：文字在卡片外

```html
<div class="mobile-features">
  <div class="feature-item">        <!-- 外层容器，控制整体布局 -->
    <div class="feature-card card">  <!-- 卡片只放图片 -->
      <img src="..." alt="..." class="mobile-img">
    </div>
    <div class="feature-name">AI随手拍</div>   <!-- 文字在卡片外面 -->
    <div class="feature-desc">拍照即识别</div>
  </div>
</div>
```

### CSS

```css
.mobile-features {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 40px;
  flex: 1;
  align-content: center;
  justify-items: center;
}
.feature-item {
  display: flex;
  flex-direction: column;
  align-items: center;
  width: 100%;
  max-width: 260px;
}
.feature-card {
  padding: 0;
  overflow: visible;
  width: 100%;
}
.mobile-img {
  width: 100%;
  height: auto;
  aspect-ratio: 9/16;
  object-fit: cover;
  border-radius: var(--radius-lg);
  display: block;
}
.feature-name {
  font-size: 18px;
  font-weight: 600;
  margin: 16px 0 6px;
  text-align: center;
}
.feature-desc {
  font-size: 14px;
  color: var(--text-secondary);
  line-height: 1.4;
  text-align: center;
  max-width: 220px;
}
```

---

## 步骤页布局（P04-P09）

### 左图右文布局

```css
.step-page {
  display: flex;
  align-items: center;
  justify-content: center;
}
.step-layout {
  display: grid;
  grid-template-columns: 1.2fr 1fr;
  gap: 64px;
  align-items: center;
  max-width: 1400px;
  width: 100%;
}
.step-image {
  border-radius: var(--radius-lg);
  overflow: hidden;
  box-shadow: 0 8px 40px rgba(0,0,0,0.12);
}
.step-num {
  font-size: 48px;
  font-weight: 800;
  color: var(--primary);
  opacity: 0.3;
  margin-bottom: 12px;
}
.step-title {
  font-size: 32px;
  font-weight: 600;
  margin-bottom: 20px;
}
.step-desc ul {
  list-style: none;
  padding: 0;
}
.step-desc li {
  font-size: 16px;
  color: var(--text-secondary);
  padding: 8px 0;
  border-bottom: 1px solid var(--border);
}
```

---

## 垂直堆叠布局（未来展望/路线图）

用于展示阶段递进关系，如：

```
第一阶段（现在）
  大脑 + 眼睛
     ↓
第二阶段（未来）
  耳朵 + 鼻子 + 嘴巴 + 腿 + 再生能源
```

### CSS

```css
.future-content {
  position: relative;
  z-index: 1;
  padding: 80px 64px;
  display: flex;
  flex-direction: column;
  align-items: center;
}
.stage-row {
  display: flex;
  justify-content: center;
  margin-bottom: 24px;
}
.stage {
  padding: 28px 36px;
  background: white;
  border-radius: var(--radius-lg);
}
.stage-wide {
  min-width: 700px;
}
.stage-items {
  display: flex;
  gap: 24px;
  flex-wrap: wrap;
  justify-content: center;
}
.stage-item {
  display: flex;
  align-items: center;
  gap: 10px;
  font-size: 14px;
  color: var(--text);
  min-width: 140px;
}
.stage-arrow {
  font-size: 28px;
  color: rgba(255,255,255,0.7);
  margin: 8px 0;
}
```

---

## 白色页面文字可见性

**问题**：在白色背景的卡片内，白色文字会看不见。

**解决**：始终显式设置文字颜色。

```css
/* 错误 */
.card h4 { }  /* 没有设置颜色，可能继承white */

/* 正确 */
.card h4 {
  font-size: 20px;
  margin-bottom: 18px;
  color: var(--text);  /* 显式设置颜色 */
}
```

---

## 验证清单

### 1. 视觉完整性
- [ ] 所有页面布局与确认文档一致
- [ ] 所有图片已填充（无占位符残留）
- [ ] 所有图标已填充（无占位符残留）
- [ ] 所有图表已生成
- [ ] 配色方案统一应用

### 2. 交互体验
- [ ] 滚动丝滑流畅
- [ ] 标签导航可跳转
- [ ] 标签页自动滚动到当前页

### 3. 视觉质量
- [ ] 网格布局对齐（3区、4区卡片大小一致）
- [ ] 元素间距统一
- [ ] 无大面积留白
- [ ] 文字颜色正确（无白色文字在白色背景上）

---

## 本地预览验证

### 启动预览

```bash
python3 -m http.server 9000 --directory /path/to/project/
```

或使用preview工具。

### 测试协议

1. **每次修改后必须先测试**
2. **使用preview工具截图验证**
3. **检查所有相关页面**
4. **确认无错位、无遗漏**

---

## 素材库资源映射示例

```
确认文档 → 素材库 → HTML

P01-IMG1（封面背景图）→ 素材库/背景图/bg-cover.jpg
P10-IMG1（场景图）→ 素材库/场景图/site-scene-01.jpg
P16-IMG1（产品图）→ 素材库/设备图/product-device-01.jpg
P16-IMG2（公司logo）→ 素材库/品牌/logo-primary.jpg
P16-CHART1（荣誉墙）→ 素材库/公司图/certification-wall.png
```

---

## AI生图提示词模板

如素材库无匹配图片，必须集中输出AI提示词表，而不是逐张询问用户。提示词要适配已确认的整体风格。

### 缺口图片提示词表格式

| 页码 | 图片位置 | 画面用途 | 素材库匹配结果 | AI提示词 | 建议比例 | 备注 |
|------|----------|----------|----------------|----------|----------|------|
| P01 | 封面背景 | 建立主题第一印象 | 未找到合适封面图 | ... | 16:9 | 写实、可叠加标题 |
| P08 | 设备图 | 展示硬件能力 | 已找到/未找到 | ... | 4:3 / 1:1 | 产品需完整显示 |

### 提示词写法

```
风格：{已确认整体风格，如Apple风格/政府汇报风/科技风}
主题：{描述}
构图：{中心/全景/特写}
色调：{主色调}
画面要求：{真实摄影/写实AI/产品图/信息图/背景图}
版式约束：{可承载标题/不要文字/不要logo/留白位置}
质量：4K, professional photography
```

### 生成要求

- 不生成真实机构logo、官方徽标或可能误导为真实授权的标识；logo优先使用素材库或用户提供文件。
- 背景图要考虑文字叠加安全区，避免主体被标题遮挡。
- 产品/设备图要完整显示，优先使用 `object-fit: contain`。
- 同一套HTML内的AI图应风格统一，但画面主题要逐页匹配，不要一套泛化风景图重复套用。
- 如用户明确要求用 `mmx-cli` 生成图片，按该工具技能执行；生成前仍要先给出提示词表。

---

## 修复与确认

### 如有问题

> **发现问题列表：**
>
> 1. P03：图片1未填充，原因：素材库无匹配图片
>    - 方案：使用AI生图 `prompt: ...`
>
> 2. P05：配色不协调
>    - 方案：调整为 `var(--primary): #3B82F6`
>
> **是否按方案修复？**
>
> A. 确认修复
> B. 有其他要求：[描述]

### 验证通过

> **验证通过。HTML稿件已完成。**
>
> 文件：`{项目名}_wireframe.html`
>
> **下一步建议进入 `openhtml-export` 流程：基于当前视觉稿生成最终完整HTML、附录图片提示词和图表说明。**

---

## 交付输出

验证通过后：

> **Wireframe完成。**
>
> - 完整HTML稿件：`{项目名}_wireframe.html`
> - 包含：功能交互、卡片布局、配色配图、风格纹理、图标图片图表
> - 素材缺口：已输出AI提示词表（如有）
> - 本地预览：`{local_preview_url}`
>
> **请确认是否进入 `openhtml-export`，用于生成最终可交付HTML和配套附录。**

---

## 快速参考清单

### 每次修改必须检查

- [ ] CSS选择器与页面ID匹配（#p16 不是 #p08）
- [ ] 网格布局使用 `repeat(n, 1fr)`
- [ ] 卡片设置 `width: 100%; box-sizing: border-box`
- [ ] 文字颜色在白色背景上可见
- [ ] 标签导航可自动滚动
- [ ] 图片使用正确的object-fit
- [ ] 测试后截图确认
