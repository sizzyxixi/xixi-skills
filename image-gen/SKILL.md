---
name: image-gen
description: AI图像生成与编辑。支持文生图、图生图（编辑现有图片）、风格转换。当用户要求画图、生成图片、编辑图片、修改图片、图片风格转换时使用此 skill。支持多种比例（1:1、3:2、16:9、21:9、9:16 等）和分辨率（标准、2K、4K）。
disable-model-invocation: false
user-invocable: true
---

# Image Gen — 通用 AI 图片生成 Skill

通过 OpenRouter API 调用生图模型生成图片，保存到 `~/Desktop/openclacky-workspace/`。

---

## 执行流程

### Step 1：检查 API Key 是否配置

运行以下命令检查：

```bash
source ~/.zshrc && echo "KEY_OK:${OPENROUTER_API_KEY:0:10}"
```

- 如果输出 `KEY_OK:sk-or-v1-`（有内容）→ 已配置，跳到 Step 3
- 如果输出 `KEY_OK:`（为空）→ 未配置，进入 Step 2

### Step 2：未配置 Key —— 引导用户完成设置

**2a. 询问用户想用哪个模型：**

向用户展示可选模型列表：

| 序号 | 模型 | modalities | 特点 | 适合场景 |
|------|------|-----------|------|---------|
| 1 | `google/gemini-2.5-flash-image` | image+text | 支持中文prompt，速度快 | 通用生图（默认推荐） |
| 2 | `black-forest-labs/flux.2-pro` | image only | 写实质量强，细节丰富 | 高质量写实图 |
| 3 | `black-forest-labs/flux.2-flex` | image only | 灵活可控，创作自由度高 | 创意设计 |
| 4 | `openai/dall-e-3` | image+text | 理解能力强，风格多样 | 创意插画 |

> **注意**：Flux 系列是 image-only 模型，脚本会自动处理 modalities 差异，无需手动区分。

让用户选择序号，或者直接输入模型 ID。

**2b. 引导用户配置 Key：**

告知用户：
1. 前往 https://openrouter.ai/keys 获取 API Key
2. 运行以下命令写入配置（替换为真实 key）：
```bash
echo 'export OPENROUTER_API_KEY=sk-or-v1-你的key' >> ~/.zshrc && source ~/.zshrc
```
3. 确认后重新检查（回到 Step 1）

### Step 3：提取 Prompt 和参数

从用户消息中提取：
- **prompt**：图片描述（中英文均可）
- **model**：用户指定的模型，默认 `google/gemini-2.5-flash-image`
- **filename**（可选）：自定义保存文件名（不含扩展名）
- **aspect_ratio**（可选）：画面比例，如 `16:9`、`9:16`、`1:1`
- **image_size**（可选）：分辨率，`1K`/`2K`/`4K`

**Prompt 优化原则：**
- 中文 prompt 可直接传入（Gemini 支持中文）
- 如果用户描述很简单（如「一只猫」），适当扩充细节（光线、风格、构图等）

### Step 4：调用生图脚本

```bash
source ~/.zshrc && ruby /Users/sizzy/.clacky/skills/image-gen/scripts/generate_image.rb "<prompt>" ["<filename>"] ["<model>"] ["<aspect_ratio>"] ["<image_size>"]
```

**参数说明（按位置顺序）：**
- 第1个：prompt（必填）
- 第2个：文件名，不含扩展名（可选，留空用 `""` 占位）
- 第3个：模型 ID（可选，留空用 `""` 占位）
- 第4个：画面比例（可选，如 `16:9`、`9:16`、`3:2`）
- 第5个：分辨率（可选，`1K`/`2K`/`4K`）

**示例：**
```bash
# 默认模型，默认参数
source ~/.zshrc && ruby ~/.clacky/skills/image-gen/scripts/generate_image.rb "一只橘猫坐在窗台上看雨，水彩风格"

# 指定比例和分辨率
source ~/.zshrc && ruby ~/.clacky/skills/image-gen/scripts/generate_image.rb "赛博朋克上海夜景" "shanghai" "" "16:9" "2K"

# 指定 Flux 模型
source ~/.zshrc && ruby ~/.clacky/skills/image-gen/scripts/generate_image.rb "a wolf in moonlight, oil painting" "" "black-forest-labs/flux.2-pro"
```

脚本 stdout 输出生成图片的完整路径。

### Step 5：告知用户结果

成功时：
> ✅ 图片已生成！
> 保存路径：`~/Desktop/openclacky-workspace/image_20260325_143021.png`
> [image_20260325_143021.png](file://~/Desktop/openclacky-workspace/image_20260325_143021.png)

失败时，根据错误信息给出对应建议（见错误排查表）。

---

## 支持的使用方式

```
画一张赛博朋克风格的上海夜景
帮我生成一张图：橙色的猫咪在樱花树下睡觉
/image-gen a beautiful sunset over snow mountains, photorealistic
用 flux 帮我生成一张高质量的产品概念图：白色简约风格的智能音箱
```

---

## 错误排查

| 错误 | 原因 | 解决方案 |
|------|------|---------|
| `KEY_OK:` 为空 | Key 未配置到 ~/.zshrc | 按 Step 2 引导用户配置 |
| `API Error 401` | Key 无效或过期 | 检查 OpenRouter 账户，重新获取 key |
| `API Error 402` | 余额不足 | 前往 openrouter.ai 充值 |
| `API Error 400` | 模型不支持此参数 | 尝试换一个模型 |
| `No image found in response` | 模型未返回图片 | 修改 prompt（避免违禁内容）或换模型 |
| `Network error` | 网络问题 | 检查网络，稍后重试 |

---

## 注意事项

- API 调用需要 10–60 秒，请耐心等待
- 图片默认以 `image_时间戳.png` 命名，文件名冲突会自动加编号
- Key 存储在 `~/.zshrc`，脚本通过 `source ~/.zshrc` 读取
- 脚本依赖 Ruby 标准库，无需额外安装 gems
