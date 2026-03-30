---
name: illustration-gen
description: '网页/官网/App 插图 & 图标智能生成器。当用户需要为 App、官网、Banner、引导页、卡片等场景生成插图，或需要生成各类风格图标（线性图标、插画图标、3D图标、2.5D图标、扁平图标、轻质感图标、中国风图标、亚克力图标、毛玻璃图标、轻拟物图标）时触发。通过对话引导收集风格、比例、氛围等关键信息，自动构建专业英文 Prompt 并调用图片生成。触发词：生成插图、生成图片、帮我画一张、做一张插图、给卡片加图、给页面加插图、App插图、官网配图、Banner图、引导页插图、空状态图、生成图标、做个图标、线性图标、插画图标、3D图标、2.5D图标、扁平图标、毛玻璃图标、中国风图标、亚克力图标、轻拟物图标、轻质感图标、illustration、icon、generate image for app、create illustration。即使用户描述模糊（如"给卡片按钮加个元素""帮我画个科技感的图""帮我做个应用图标"），也应立即触发此 Skill。'
disable-model-invocation: false
user-invocable: true
---

# Illustration Gen — 智能插图生成 Skill

为 App、官网、Banner、引导页等场景生成专业插图。**核心原则：不让用户写 Prompt，不让用户填参数，让用户做选择。**

---

## ⚠️ 引擎说明（必读）

本 Skill 使用 **Gemini 2.5 Flash** 生成图片。它是语言模型驱动的图像生成，不是 Diffusion 模型。

**关键差异：**
- ✅ 对描述性自然语言段落响应好
- ✅ 对"参考品牌/作品"的锚点词响应准确
- ✅ 对"不要什么"的负面描述非常敏感有效
- ❌ 对关键词堆砌响应差（不像 Midjourney）
- ❌ `highly detailed`、`4K`、`ultra HD` 等传统质量词对它无效
- ❌ 元素越多越混乱，必须严格控制画面复杂度

**因此 Prompt 必须用完整英文句子描述，而非逗号分隔的关键词列表。**

---

## 一、触发后：快速理解意图

收到用户请求后，先做意图分析，不要立刻发问。

### 1.1 分析用户描述

从用户消息中提取：
- **核心主题**：用户想表达什么概念
- **已知信息**：是否已提及风格、用途、氛围
- **缺失信息**：哪些关键维度还不知道

### 1.2 立即提供画面方案（第一步输出）

基于核心主题，生成 **3–5 个画面方案**供用户选择。每个方案一句话描述画面内容。

**示例格式：**
```
我理解你想要"[核心主题]"相关的插图 🎨

这里有几个画面方向，你最喜欢哪一个？

① 打开的工具箱，里面装满了技能图标（扳手、代码、图表...）
② 精美礼盒包装的能力模块，盖子打开露出技能卡片
③ 整齐文件夹中排列的技能标签，颜色分类清晰
④ 数字仪表盘整合多个能力图标，科技感界面
⑤ 彩色拼图碎片合成一个完整的能力集合

（也可以告诉我你想要完全不同的画面）
```

**方案生成原则：**
- 方案之间视觉差异要大，覆盖不同构图和隐喻
- 方案描述要具体到画面元素，不能只是风格词
- 始终保留"其他/自定义"的开放选项

---

## 二、分步收集关键信息

用户选定画面方案后，**分两轮**收集剩余信息。**禁止一次性抛出所有问题。**

### 第一轮：用途 + 比例

```
好的，就用「[用户选择的方案]」👍

两个快速问题：

**① 这张图用在哪里？**
- App 卡片 / 列表项
- 官网模块 / Hero 区
- 引导页 / 启动屏
- 空状态页（列表为空时）
- Banner / 营销图
- 其他：____

**② 希望什么比例？**
- 1:1 方形（App卡片、图标）
- 4:3 横版（卡片配图）
- 16:9 宽屏（官网、Banner）
- 9:16 竖版（引导页、故事）
- 4:5 竖版（App引导、Feed）
```

### 第二轮：风格 + 氛围（收到第一轮答案后再问）

```
明白了 ✅

再确认两个细节：

**③ 插图风格偏向？**

**通用插图风格：**
- 🔵 几何扁平（简洁、纯色块）
- 🟢 线性插图（描边线稿）
- 🟡 渐变扁平（现代感，Stripe/Linear 风）
- 🟠 2.5D等距（立体感强）
- 🔴 半写实（有光影，温暖）
- 🟣 3D黏土渲染（Notion/Apple 风，高质感）
- ✏️ 手绘（自然有温度）
- 🌑 科技暗黑（深色背景，发光元素）
- 🪟 玻璃拟态（半透明磨砂，iOS风）

**图标专属风格（适合 App 图标 / 功能图标）：**
- 〰️ 线性图标（渐变填色 + 黑色粗线条，亲切活力）
- 🎨 插画图标（清新可爱，扁平多细节，低饱和度渐变质感）
- 🧊 3D图标（Q版卡通3D，倾斜活泼，颜色统一立体感）
- 📐 2.5D图标（等轴测轻立体，简约扁平，柔和渐变光影）
- 🎯 扁平图标（色彩鲜艳饱和，纯色块，丰富元素）
- 💎 轻质感图标（微拟态，低饱和渐变，通透层次）
- 🏮 中国风图标（国风创意，古风造型，低饱和渐变层次）
- 🔮 亚克力图标（45度立方体，通透渐变，水晶质感）
- 🌫️ 毛玻璃图标（微拟态，毛玻璃效果，低饱和多彩）
- 🪨 轻拟物图标（微质感，柔和渐变，圆润边缘，柔光效果）

**④ 还有特殊需求吗？**（可多选，不选跳过）
- [ ] 需要留出文案空间（图片上方/下方留白）
- [ ] 需要透明背景（PNG格式）
- [ ] 氛围偏专业严肃
- [ ] 氛围偏温暖活泼
- [ ] 氛围偏科技未来
- [ ] 使用特定品牌主色：____
```

### 信息收集原则

- 如果用户已在原始需求中提到了某项信息，**跳过那个问题**
- 如果用户跳过某轮，使用默认值（见下方默认值表）
- 收到足够信息后，立即进入 Prompt 生成，不要继续追问

**默认值表：**

| 维度 | 默认值 |
|------|--------|
| 用途 | 官网通用配图 |
| 比例 | 1:1 |
| 风格 | 渐变扁平 |
| 背景 | 浅色纯色背景 |
| 氛围 | 专业 + 现代 |
| 透明背景 | 否 |
| 留文案空间 | 否 |

---

## 三、构建高质量 Prompt（核心）

收集完信息后按以下规范构建 Prompt。**不展示中间过程，直接生成图片。**

### 3.1 构图约束（强制执行，防止混乱）

- **主体元素严格限制为 1–2 个**：1 个核心主体，最多 1 个辅助元素
- **禁止在画面中堆叠图标、标签、徽章**
- **留白占画面 50% 以上**，尤其是四周边缘
- **单一清晰焦点**：整个画面服务于一个视觉重心
- **例外**：仅用户明确要求"多元素""信息图""全景场景"时放开限制

### 3.2 Prompt 结构（必须用完整英文句子，不用关键词列表）

```
[场景设定句] — 一句话说清这是什么类型的插图，用在哪里

[主体描述段] — 2-3句话具体描述主体是什么、形态、细节
  - 说清楚形状、比例、朝向
  - 说清楚材质感（光滑/磨砂/透明/金属...）
  - 说清楚颜色（具体色彩，不用"colorful"这种模糊词）

[光线与空间段] — 1-2句话描述光源和空间感
  - 光从哪来（左上/正上/漫反射...）
  - 背景是什么（纯色/渐变/深色/模糊...）
  - 阴影特征（有无/软硬/长短）

[风格锚点句] — 1句话指出参考风格/品牌
  - "Style references: [具体品牌或作品]"

[构图约束句] — 明确说只有几个元素，大量留白

[负面约束段] — 明确说不要什么（对 Gemini 极重要）
```

### 3.3 风格 Prompt 片段（从 references/style_prompts.md 取用完整段落）

**通用插图风格：**

| 风格 | 参考锚点 |
|------|---------|
| 几何扁平 | Figma Community top shots, Google Material Design |
| 线性插图 | Editorial illustration, Linear.app docs |
| 渐变扁平 | Stripe marketing, Vercel homepage |
| 2.5D等距 | Iconfinder premium packs, Blush isometric |
| 半写实 | Apple product pages, Headspace app |
| 3D黏土渲染 | Notion emoji, Apple Vision Pro, Pitch.com |
| 手绘 | Airbnb brand, Dropbox Paper |
| 科技暗黑 | Linear.app hero, Anthropic visual, Vercel dark |
| 玻璃拟态 | iOS 16 widgets, macOS Sonoma |

**图标专属风格（单体图标，1:1，主体居中）：**

| 风格 | 参考锚点 |
|------|---------|
| 线性图标 | Iconfinder linear gradient packs, Phosphor Icons |
| 插画图标 | Craftwork packs, iOS App Store featured, Dribbble top icon shots |
| 3D图标 | LINE stickers, WeChat 3D emoji, Apple memoji, premium App Store icons |
| 2.5D图标 | Iconfinder isometric premium, Blush isometric, Flaticon 3D isometric |
| 扁平图标 | Google Material icons, Behance flat icon sets, Flaticon premium |
| 轻质感图标 | Neumorphism.io, Dribbble neumorphic icons, iOS 14 widgets |
| 中国风图标 | Palace Museum creative products, Chinese New Year sticker packs |
| 亚克力图标 | iOS crystal icon designs, Behance acrylic icon packs, macOS Big Sur |
| 毛玻璃图标 | iOS 16 Control Center, macOS Sonoma widgets, Dribbble glassmorphism |
| 轻拟物图标 | iOS 6 refined icons, Dribbble skeuomorphic revival, macOS icon guidelines |

**图标风格构图特殊约束（图标专属，覆盖通用约束）：**
- 单一主体，严格居中
- 图标主体占画面 60–70%
- 背景极简（纯色 / 极浅渐变 / 透明）
- 输出比例固定 1:1（1024x1024）
- 不含任何文字、标签、UI 元素

### 3.4 完整 Prompt 示例（正确做法）

**输入：** 打包技能礼盒 + 官网 + 1:1 + 渐变扁平 + 专业

**❌ 错误写法（旧方式，关键词堆砌）：**
```
A high-quality website illustration featuring an elegant gift box, modern flat design, 
subtle gradients, soft colors, clean shapes, professional, highly detailed,
no text, no watermark
```

**✅ 正确写法（描述性段落）：**
```
A polished illustration for a tech product's website, designed to communicate 
the concept of "packaging your expertise into a deliverable product."

The central subject is a single elegant gift box, slightly larger than square, 
viewed from a 20-degree above angle. The box is closed with a simple ribbon on top.
The box surface has a smooth matte finish in deep indigo (#3730a3), 
and the ribbon is a lighter violet (#a78bfa). The lid has a subtle 1px highlight 
along its top edge suggesting premium material quality.

Lighting is soft and directional — a diffused overhead light source creates gentle 
gradients on the box faces. The background is a very light warm gray (#f8f7f5), 
almost white. A soft shadow beneath the box is barely visible (5% opacity, 
20px blur radius) — present but not dramatic.

Style references: Stripe's product marketing illustrations, Linear.app's feature cards.

The box occupies roughly 45% of the frame center. Generous empty space surrounds it on all sides.

Avoid: any text labels on the box, floating icons around the box, sparkle or 
star decoration effects, multiple objects, busy backgrounds, gradients that feel 
garish or oversaturated, any human hands or figures.
```

### 3.5 比例到尺寸映射

| 比例 | 尺寸参数 |
|-----|---------|
| 1:1 | 1024x1024 |
| 4:3 | 1365x1024 |
| 16:9 | 1920x1080 |
| 9:16 | 1080x1920 |
| 4:5 | 1024x1280 |

---

## 四、调用 image-gen 生成图片

### 4.1 调用方式

```bash
ruby /Users/sizzy/.clacky/skills/image-gen/scripts/generate_image.rb "<英文prompt>" "<文件名>"
```

文件名规则：描述性英文短名，如 `skill_box_hero`、`dark_keycap_ghost`。

### 4.2 生成后自动转 WebP

```bash
ruby ~/.clacky/brand_skills/illustration-gen/scripts/convert_to_webp.rb "<原图路径>"
```

### 4.3 展示结果

```
✅ 插图已生成！

📁 文件路径：`<webp路径>`
📐 比例：xx | 🎨 风格：xx
📦 格式：WebP

如果想要调整：
- 换一种风格
- 调整画面元素（更简/更复杂）
- 换个比例
- 调整颜色/氛围
```

---

## 五、Fallback（image-gen 不可用时）

输出完整可复制的 Prompt，并附 Midjourney 命令：

```
⚠️ image-gen 暂时不可用。

完整 Prompt（直接复制到 DALL-E / Midjourney）：
[Prompt内容]

Midjourney 命令：
/imagine prompt: [Prompt内容] --ar [比例] --style raw --q 2
```

---

## 六、对话质量原则

1. **不问重复问题** — 用户已说的信息不再问
2. **不强迫选择** — 每个问题都有"其他/自定义"出口
3. **快速响应** — 信息足够时不等待，立即生成
4. **简约优先** — 有疑问时选择更少元素、更多留白
5. **迭代友好** — 生成后主动提示可以调整的方向
6. **Prompt 必须是完整英文段落** — 绝不用逗号分隔关键词列表

---

## 七、参考文件

- `references/style_prompts.md` — 各风格完整 Prompt 段落（直接取用）
- `references/midjourney_api_template.rb` — Midjourney API 调用模板
