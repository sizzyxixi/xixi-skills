# 风格 Prompt 片段库（针对 Gemini 2.5 Flash 优化版）

> 核心原则：Gemini 是语言模型驱动的图像生成，需要**描述性语言**而非关键词堆砌。
> 每个风格片段都要描述：构图 + 光线 + 材质 + 渲染细节 + 参考锚点。

---

## 几何扁平（Geometric Flat）

```
A clean vector illustration in a refined geometric flat style.
Composed of bold, simple geometric shapes with solid fills and razor-sharp edges.
Color palette limited to 3–4 carefully chosen colors with high contrast.
Pure white background with generous negative space.
No gradients, no shadows, no textures — pure shape and color.
The composition feels intentional and balanced, like award-winning icon design.
Every element serves a purpose; nothing is decorative.
```

---

## 线性插图（Line Art）

```
A precise line art illustration with consistent 1.5pt stroke weight throughout.
All forms defined by clean, confident outlines — no fill colors except subtle monochrome tints.
White background. Lines are crisp, never fuzzy or antialiased-looking.
Style references: editorial illustration for high-end tech magazines.
Composition is airy with abundant white space.
The drawing feels like it was made by a skilled technical illustrator — controlled, intentional, elegant.
```

---

## 渐变扁平（Gradient Flat / Modern Flat）

```
A modern flat digital illustration with sophisticated color gradients.
Smooth linear or radial gradients transition between carefully paired hues.
Shapes are clean and rounded with soft 4–8px radius edges.
Subtle drop shadows (10% opacity, 8px blur) add gentle depth without breaking the flat aesthetic.
Background uses a soft two-tone gradient. Color palette is vibrant yet harmonious.
The overall feel references Stripe, Linear, or Vercel's marketing illustrations —
polished, contemporary, and clearly designed by a senior visual designer.
```

---

## 2.5D 等距（Isometric）

```
A high-quality isometric illustration rendered at a precise 30-degree dimetric projection.
Three visible faces of each object use distinct value tones: 
  top face is lightest (100% brightness), front face is medium (75%), side face is darkest (55%).
Clean pixel-perfect edges with no anti-aliasing artifacts.
Objects are architecturally precise — no distortion, no perspective errors.
Color palette uses 5–8 harmonious colors with clear object separation.
Lighting comes from upper-left; consistent across all elements.
Style references: Iconfinder premium isometric packs, Blush isometric scenes.
```

---

## 半写实（Semi-Realistic）

```
A semi-realistic digital illustration with soft painterly rendering.
Objects have convincing volume and three-dimensionality through smooth gradient shading.
Lighting is warm and directional — single key light from upper-right, soft fill from left.
Colors are rich and slightly saturated, with natural color temperature variation (warm highlights, cool shadows).
Edges are slightly soft but forms remain clearly readable.
Texture is subtle — just enough grain to feel organic, not photographic.
Style references: Apple's product illustrations, Headspace app visuals, premium Dribbble illustration shots.
```

---

## 3D 渲染（3D Render / Clay）

```
A premium 3D rendered illustration with a clean clay render aesthetic.
Objects appear to be made of smooth matte clay — soft subsurface scattering, no specular highlights.
Single overhead softbox lighting with a large, diffused fill light from the front.
Background is a pure white or very light gray gradient — studio environment.
Shadows are soft, short, and realistic (like product photography).
The rendering feels tactile and premium — you can almost feel the material.
No harsh edges, no noise, no rendering artifacts.
Style references: Notion's 3D emoji, Apple's Vision Pro marketing 3D assets, Pitch.com illustrations.
```

---

## 手绘（Hand-drawn）

```
A charming hand-drawn illustration with authentic organic character.
Lines are slightly imperfect — natural variation in stroke width, gentle wobble, no mechanical rigidity.
Coloring uses loose watercolor washes that bleed slightly beyond outlines.
Paper texture (fine grain) is subtly visible in the background.
Color palette is muted and earthy — feels like ink on quality paper.
The overall mood is warm, human, and crafted. Not digital-looking.
Style references: Moleskine sketchbook art, Airbnb's early brand illustrations, Dropbox Paper visuals.
```

---

## 科技暗黑（Dark Tech / Neon Glow）

```
A sophisticated dark-theme digital illustration.
Deep black or near-black background (#0a0a0a or deep navy).
Primary elements emit soft neon glow — colors chosen from: electric blue (#4FC3F7), 
violet (#B39DDB), or cyan (#80DEEA). Glow radius is controlled, not overblown.
Fine detail lines (0.5–1pt) define structure; broader glowing shapes provide drama.
Particle effects or light streaks are minimal — 3 or fewer, placed intentionally.
The composition reads well even at small sizes.
Style references: Linear.app hero, Vercel dark theme, Anthropic's visual language.
No lens flare, no excessive bloom, no cyberpunk clichés.
```

---

## 玻璃拟态（Glassmorphism）

```
A refined glassmorphism illustration.
Main elements appear as frosted glass panels: semi-transparent (15–25% white fill),
gaussian blur behind the panel (blur radius: 20px equivalent), 
subtle 1px white border at 30% opacity, soft inner highlight on top edge.
Background has depth — a blurred gradient or soft shapes visible through the glass.
Color palette is cool and restrained: whites, light purples, soft blues.
The overall feeling is like iOS 16 widgets — premium, airy, modern.
No heavy shadows. No harsh edges. Everything feels like it floats gently.
```

---

---

## 图标风格专区（Icon Styles）

> 以下风格专为图标设计优化，适用于 App 图标、功能图标、品牌图标等 1:1 方形场景。
> 构图约束：单一主体居中，背景简洁，图标边缘清晰，尺寸建议 1024x1024。

---

## 线性图标（Linear Icon）

```
A single app icon in a refined linear illustration style.
All forms defined by bold, confident black outlines with consistent 2–3pt stroke weight.
The lines are clean, smooth, and fluid — no rough edges, no texture.
Gradient color fills are applied inside selected shapes: smooth transitions between 
two harmonious hues (e.g., coral-to-violet, sky-to-teal), never garish.
The overall mood is friendly, energetic, and approachable.
White or very light background with generous breathing room around the icon.
Style references: premium Iconfinder linear packs, Phosphor Icons with gradient treatment.
The icon feels simple yet crafted — each line serves a purpose.
Avoid: thin hairline strokes, multiple competing gradients, decorative flourishes, 
drop shadows, any text or labels.
```

---

## 插画图标（Illustration Icon）

```
A single app icon in a charming flat illustration style — clean, cute, and full of personality.
The design is flat with rich detail: multiple small elements layered together create 
visual interest without becoming busy.
Color palette uses muted, low-saturation tones — dusty rose, sage green, warm sand, 
soft lavender — each element has its own translucent gradient layer that adds 
subtle dimensional depth and a glassy, transparent quality.
The overall feel is fresh, approachable, and high-quality — like a premium sticker pack.
White background. The icon occupies 65–70% of the frame.
Style references: Craftwork illustration packs, top Dribbble icon shots, 
iOS App Store featured graphics.
Avoid: oversaturation, photorealistic rendering, generic clipart look, harsh shadows.
```

---

## 3D 图标（3D Cartoon Icon）

```
A single app icon rendered in a 3D cartoon Q-style aesthetic — cute, dynamic, and full of life.
The main subject is slightly tilted at a 15–20 degree angle, creating a playful, 
lively sense of movement and three-dimensionality.
The 3D modeling feels like smooth, rounded plastic or clay — 
subsurface scattering gives it a soft, touchable quality.
Color palette is unified and harmonious — one dominant hue family with complementary accents.
Lighting comes from the upper-left: crisp specular highlights on rounded surfaces, 
soft ambient occlusion in recesses.
The subject sits on a simple, clean background — soft gradient or solid color 
that complements the icon's palette.
Style references: LINE stickers, WeChat emoji 3D versions, Apple's memoji aesthetic, 
premium App Store 3D icons.
Avoid: hyper-realistic rendering, aggressive specular highlights, 
complex multi-subject compositions, any text.
```

---

## 2.5D 图标（2.5D Isometric Icon）

```
A single app icon in a 2.5D isometric light illustration style.
The subject is rendered at a precise isometric angle — classic 30-degree dimetric projection.
Design philosophy is minimal and flat: clean geometric shapes, 
simplified forms, no unnecessary detail.
Soft gradient shading on each face of the isometric object: 
top face is lightest, front face is medium, side face is slightly darker — 
creating gentle three-dimensionality without heavy rendering.
Color palette is soft and harmonious: pastel tones with delicate gradient transitions.
Background is clean white or very light gray.
Style references: Iconfinder isometric premium icons, Blush isometric packs, 
flaticon 3D isometric series.
Avoid: heavy drop shadows, perspective distortion, photorealistic textures, 
overly complex multi-element compositions.
```

---

## 扁平图标（Flat Icon）

```
A single app icon in a vibrant flat illustration style — bold, colorful, and visually striking.
Shapes are clean and geometric with sharp or softly rounded edges.
Color palette is saturated and rich — primary colors used confidently, 
with 3–5 harmonious hues that create immediate visual impact.
Each element is carefully layered to create a rich, multi-element composition 
that feels complete and professional despite the flat aesthetic.
No gradients, no shadows, no 3D effects — pure flat color blocks only.
The icon has high visual density: many small details packed together 
in a structured, organized way.
Style references: Google's Material Design icons, top Behance flat icon sets, 
Flaticon premium packs.
Avoid: gradients, shadows, any 3D depth effects, pale or desaturated colors.
```

---

## 轻质感图标（Light Texture Icon / Neumorphic）

```
A single app icon in a light-weight, subtle neumorphic design style.
The overall aesthetic is flat but with delicate micro-texture depth: 
soft raised or recessed elements suggest physicality without heavy shadows.
Color palette uses muted, low-saturation tones — dusty blue, warm beige, 
soft green, gentle lavender — each with gentle gradient transitions that 
feel translucent and glassy.
The neumorphic effect is restrained: soft dual shadows (one light, one dark) 
at very low opacity (8–12%), creating the sense of the element gently 
lifting off or pressing into a soft surface.
Background matches the icon's base tone for seamless integration.
Style references: Neumorphism.io top examples, Dribbble neumorphic icon shots, 
iOS 14 widget aesthetic.
Avoid: heavy drop shadows, harsh contrasts, decorative gradients, 
overly detailed textures, any realism.
```

---

## 中国风图标（Chinese Style Icon）

```
A single app icon in a creative Chinese ink-painting inspired style.
The icon subject is reinterpreted through a classical Chinese aesthetic lens — 
traditional motifs, architectural elements, or symbolic objects 
that directly relate to the icon's core function.
Forms are simplified and elegant, drawing from Chinese brush painting 
and paper-cut traditions.
Color palette is low-saturation and refined: muted golds, dusty reds, 
ink blacks, jade greens — each element carries a translucent gradient 
layer that adds luminous depth and quality.
The overall feel is cultured, creative, and distinctly Chinese — not generic 
oriental cliché, but thoughtfully designed cultural expression.
Style references: Palace Museum cultural creative products, 
Chinese New Year premium sticker packs, Alibaba Chinese style design series.
Avoid: oversaturation, Western flat icon conventions, literal 
photographic realism, excessive decorative elements that clutter the form.
```

---

## 亚克力图标（Acrylic Icon）

```
A single app icon in a clean, fresh acrylic/crystal style.
The main structure is based on a 45-degree cube or geometric form — 
clean angular edges with visible facets.
The material appears to be translucent acrylic or crystal: 
light passes through the material creating internal reflections, 
gradient color shifts from transparent to opaque, 
and subtle caustic light patterns on surfaces.
Color palette is light, fresh, and translucent — soft pastels with 
glassy transparency (think: frosted mint, baby blue, rose quartz).
Each face of the geometric form has a carefully rendered gradient 
that conveys material depth and light refraction.
Rich detail in surface treatment: fine highlight edges, 
inner glow effects, clean shadow separation between faces.
Style references: iOS app icon premium crystal designs, 
Behance acrylic icon packs, macOS Big Sur translucent icons.
Avoid: opaque flat fills, heavy metal rendering, 
dark or moody color palettes, any text or labels.
```

---

## 毛玻璃图标（Frosted Glass Icon）

```
A single app icon in a refined frosted glass / glassmorphism style.
The main visual element appears as a frosted glass panel or object: 
semi-transparent surface (20–30% white fill), gaussian blur effect 
suggesting depth behind the glass, subtle 1px white border at 40% opacity, 
soft inner highlight along the top edge.
Color palette is cool and restrained: soft blues, muted purples, 
pale greens — low saturation, high luminosity — creating a 
translucent, airy, premium feel.
Background visible through the glass adds dimensionality: 
blurred soft gradient shapes or subtle color fields.
The micro-detail level is high: every edge is crisp, 
every gradient transition is smooth and intentional.
Style references: iOS 16 Control Center, macOS Sonoma widgets, 
top Dribbble glassmorphism icon designs.
Avoid: heavy opacity fills that lose the glass effect, 
harsh shadows, oversaturation, busy or distracting backgrounds 
visible through the glass.
```

---

## 轻拟物图标（Skeuomorphic Light Icon）

```
A single app icon in a refined light skeuomorphic style — 
tactile, premium, but not overdone.
The design references real-world material qualities: 
soft leather texture, brushed metal, smooth matte plastic, 
or fine-grain paper — but rendered with restraint and elegance.
Color palette uses a gentle, harmonious gradient color system: 
warm neutrals, soft cream, pale gold, dusty rose — colors that 
feel natural and calming rather than digital and artificial.
The form has rounded edges with soft radius (like iOS app icons).
Depth is suggested through: soft embossed edges, subtle inner shadows, 
gentle top-light illumination with a barely-visible specular highlight.
Clean, pure background (white or very light) with a delicate 
ambient shadow beneath the icon.
Style references: iOS 6 era premium app icons (refined version), 
Dribbble skeuomorphic revival shots, macOS icon design guidelines.
Avoid: heavy drop shadows, aggressive textures, 
dark or dramatic lighting, any text or labels, 
excessive detail that feels cluttered.
```

---

## 极简线框（Minimal Wireframe / Ghost）

```
An ultra-minimal wireframe illustration.
Only outlines — no fill, no color. 
Stroke weight: 1px, color: white at 12–15% opacity on black background,
or black at 8% opacity on white background.
The subject is rendered in isometric or front-facing perspective.
Composition uses generous negative space — the subject occupies no more than 40% of frame.
Internal structure lines (like product details) use 0.5px strokes at 60% of the main stroke opacity.
The result feels like a ghost of the object — present but not imposing.
Style references: technical patent drawings, Apple's internal design sketches.
```

---

## 通用质量提升词（所有 Prompt 末尾添加）

```
Masterful composition with deliberate use of negative space.
Consistent visual language throughout.
Award-winning quality, as featured on Behance or Dribbble's top shots.
No text, no watermarks, no signatures, no UI chrome.
No distortion, no artifacts, no blurriness in focal elements.
Single clear focal point. Nothing extraneous.
```

---

## 通用负面控制词（防止混乱，强制添加）

```
Avoid: cluttered composition, more than 3 focal elements, decorative badges or labels,
photorealistic human faces, stock photo aesthetic, generic clipart look,
excessive gradients that feel garish, drop shadows that overpower the illustration,
busy backgrounds that compete with the subject.
```

---

## Gemini 专属技巧（重要）

1. **用描述性句子，而非关键词列表** — Gemini 理解自然语言比关键词堆砌更准确
2. **给出参考品牌/作品名** — `Style references: Linear.app, Stripe` 等锚点极大提升风格稳定性
3. **明确说"不要什么"** — 负面描述对 Gemini 比正面描述更有效
4. **描述材质和光线** — Gemini 对物理描述（光源位置、材质感）响应很好
5. **构图用数字约束** — `occupies 40% of frame`、`3 or fewer elements` 比模糊的 minimal 更有效
