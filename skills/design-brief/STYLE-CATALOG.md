# Style Catalog

Curated reference of 12 production-viable UI aesthetics. Use this during Branch A (calibration), Branch C (finding references for a vibe), and Branch D (offering sharply contrasting options to an undecided user).

## How to Mix Styles Safely

Mixing freely creates visual mud. Use **one structural grammar** + at most **one secondary mood/accent influence**:
- **Structural grammar** owns layout density, border/shadow model, corner radius, and component shapes (e.g., Neobrutalism's thick stroke + hard offset shadow).
- **Secondary influence** may tweak only color temperature, typography flavor, or micro-motion (e.g., Neobrutalism structure + Warm Organic paper canvas `#F7F1E3`).
- Never mix two competing depth models (e.g., hard offset shadows `blur=0` + frosted glass blur on the same screen).

---

## 1. Neobrutalism
- **Visual grammar:** Off-white/cream or bright flat canvas; thick dark ink borders (`2–3dp`/`px`, `#111111`); hard offset shadows (`blur = 0`, offset `3–6dp`); sharp-to-mild corners (`0–10dp`); saturated pop accents (acid yellow, coral, electric blue, mint, lavender); heavy geometric/grotesk display type paired with crisp body sans.
- **Motion:** Tactile mechanical press — button/card translates diagonally (`+offsetX, +offsetY`) to cover its shadow on press.
- **Real-world analogies:** Gumroad, Figma Config badges, Poolsuite-inspired modern indie tools, Notion-meets-zine creator apps.
- **Best-fit modes:** `Persuade`, bold `Operate` (personal finance, habit trackers, indie utilities, creative tools).
- **Platform watch-outs:** On Android daily-driver apps (`Operate`), keep 70%+ canvas calm off-white so neon accents do not fatigue eyes. Replace Material `elevation` blur shadows with custom hard-offset drawing (`Modifier.neoShadow` / `BoxShadow(blurRadius: 0)`). Always use dark ink (`#111111`) on bright yellow/mint/cyan accents for contrast.
- **Anti-patterns:** Soft blur shadows, low-contrast pastel borders, thin hairlines mixed randomly with thick strokes, glass blur overlays.

## 2. Swiss Editorial Minimalism
- **Visual grammar:** Pure white or crisp light-gray canvas; hairline dividers (`1px`/`1dp`) and generous whitespace instead of boxes; minimal/zero shadows; sharp corners (`0–4dp`); single disciplined accent color (often vermilion, cobalt, or emerald); strong typographic scale and strict grid alignment (neo-grotesk like Inter/Helvetica/Neue Haas + optional mono for data).
- **Motion:** Crisp, fast, linear/decelerated fades and slides; zero bounce.
- **Real-world analogies:** Linear (light), Rauno/Swiss posters, Bloomberg/Stripe docs, Teenage Engineering manuals (grid discipline).
- **Best-fit modes:** `Read`, precision `Operate`, `Persuade` for authoritative products.
- **Platform watch-outs:** Without careful type scale & spacing hierarchy, minimal UIs look unfinished. Let alignment and font weight carry structure instead of wrapping every group in a card.
- **Anti-patterns:** Nested cards inside cards, decorative drop shadows, rainbow category colors, overly tiny body copy.

## 3. Tactile Bento / Soft Industrial
- **Visual grammar:** Soft neutral stone/slate canvas (`#F2F2F0` or `#0E0F11`); modular rounded cards (`16–24dp`) arranged in tight, purposeful bento proportions; subtle inner borders or crisp 1dp strokes; tiny hardware-inspired accents (LED status dots, mono readouts, knurled/segmented toggles); clean sans + monospace for metrics.
- **Motion:** Springy segmented transitions, subtle scale depression (`0.98`) on press, crisp haptic ticks.
- **Real-world analogies:** Nothing OS, Raycast, Apple Weather/Fitness widgets, Cron/Notion Calendar, Teenage Engineering hardware companions.
- **Best-fit modes:** `Operate` (dashboards, trackers, media/utility apps, smart-device companions).
- **Platform watch-outs:** Avoid turning every phone screen into cramped 2-column micro-tiles; keep bento grids readable on `360dp` Android widths with a clear hero tile.
- **Anti-patterns:** Identical 1×1 tiles with no visual anchor, blurry neon glows, inconsistent corner radii between parent and child cards.

## 4. Retro Pixel / Handheld
- **Visual grammar:** Strictly limited palette (4–16 curated colors, e.g., DMG olive/cream, Game Boy Color, PICO-8, SNES warm dusk); integer-aligned crisp edges (`0dp` radius or stepped pixel borders); hard pixel drop shadows; authentic bitmap/pixel font for display/headers paired with legible high-contrast sans or crisp pixel font for short labels.
- **Motion:** Stepped/snappy frames (`8–12fps` feel or instant state swaps), satisfying chiptune-inspired micro-feedback (optional).
- **Real-world analogies:** Game Boy / GBA system menus, PICO-8, Stardew Valley UI panels, retro pocket utilities.
- **Best-fit modes:** Games, niche hobby/habit apps, `Experience`, playful indie tools.
- **Platform watch-outs:** Never put long paragraphs or dense Indonesian form labels in ultra-small pixel fonts — use a crisp readable body font if reading load is high, reserving pixel fonts for titles, numbers, and badges. Ensure anti-aliasing is disabled only on pixel-art sprites/icons, not on accessibility text.
- **Anti-patterns:** Mixing smooth vector blur shadows with pixel borders, blurry upscaled icons, unreadable sub-10px pixel body text.

## 5. Frosted Glass & Depth
- **Visual grammar:** Rich atmospheric background (photography, subtle mesh, or calm dark gradient); translucent layered surfaces (`alpha` 10–25% dark / 60–80% light) with backdrop blur; crisp `1dp` specular top/inner highlight stroke; generous rounded corners (`20–28dp`); refined modern sans-serif.
- **Motion:** Smooth fluid sheets, parallax depth, gentle scale/opacity morphing.
- **Real-world analogies:** iOS/visionOS system sheets, Arc browser overlays, modern weather & music players.
- **Best-fit modes:** `Experience`, media players, ambient `Operate`, `Persuade` hero overlays.
- **Platform watch-outs:** Real-time blur (`RenderEffect` / `BackdropFilter`) can hurt battery and frame rate on mid/low-tier Android devices — test early, cap blur layers to overlays/nav bars, and provide solid-tint fallback for `minSdk < 31`. Double-check contrast over busy images.
- **Anti-patterns:** Glass stacked 4 layers deep, illegible white text over bright blurred spots, blur applied to every scrolling list item.

## 6. Warm Organic / Paper Craft
- **Visual grammar:** Warm ivory, sand, linen, or parchment canvas (`#FAF5EC`, `#F4EFE6`); muted earth accents (terracotta, sage, mustard, deep forest, warm charcoal `#2B2620`); soft hairline borders or subtle ink strokes; editorial serif headlines + friendly humanist sans body; generous breathing room and rounded organic shapes (`12–20dp`).
- **Motion:** Gentle easing, paper-like subtle slide/fade transitions, calm pace.
- **Real-world analogies:** Bear Notes, Kinfolk, Day One journal, Headspace (calm branch), Readwise Reader warm theme.
- **Best-fit modes:** `Read`, journaling, note-taking, wellness, recipe, finance calm apps.
- **Platform watch-outs:** Keep warm ink dark enough (`#2B2620` instead of washed-out brown) to maintain `>= 4.5:1` contrast outdoors on mobile screens.
- **Anti-patterns:** Cold `#000000`/`#FFFFFF` harsh contrasts mixed in, neon buttons, crowded dashboard density.

## 7. Terminal / Cyber Utility
- **Visual grammar:** Deep charcoal/near-black canvas (`#0B0E11`, `#101418`) — avoid pure eye-searing `#000000` with pure `#00FF00`; monospace primary or paired with crisp technical sans; sharp `0–4dp` corners; `1dp` structural borders (often bracketed labels or status bars); single high-legibility phosphor/amber/cyan/ice-blue accent plus semantic states.
- **Motion:** Fast snappy transitions, crisp cursor/status ticks, minimal bloat.
- **Real-world analogies:** Warp, lazygit/btop TUIs, Linear dark technical corners, developer telemetry tools.
- **Best-fit modes:** DevTools, CLI companions, monitoring, power-user `Operate`.
- **Platform watch-outs:** Ensure touch targets stay `>= 48dp` even when visual density feels compact like a terminal. Keep line heights comfortable for Indonesian words that run slightly longer than short English codes.
- **Anti-patterns:** Unreadable matrix-green text on black, fake ASCII noise that hides real data, cramped sub-40dp tap buttons.

## 8. Playful Gamified / Pop-UI
- **Visual grammar:** Clean bright canvas (`#FFFFFF` / soft sky cream); chunky friendly rounded corners (`16–24dp`); thick soft-colored bottom "3D lip" button depth (darker tint bottom border `4dp`, no fuzzy blur); cheerful high-clarity accents (leaf green, sky blue, sunny amber, berry); rounded friendly sans (Nunito/Fredoka/Plus Jakarta Sans style); expressive badges, progress rings, and streaks.
- **Motion:** Bouncy springs, celebratory micro-confetti/pulse on milestones, crisp press-down button travel.
- **Real-world analogies:** Duolingo, Finch, Forest, Brilliant.
- **Best-fit modes:** Education, habit builders, kids/family apps, fitness streaks, consumer `Operate`.
- **Platform watch-outs:** Reserve celebration motion and bright color fills for milestones and primary CTAs; keep repetitive daily input forms calm and fast.
- **Anti-patterns:** Every single button screaming in a different saturated color, annoying unskippable animations blocking quick tasks.

## 9. High-Contrast Brutalist Mono
- **Visual grammar:** Strict black-and-white (`#0A0A0A` & `#F7F7F7`) with zero color or a single emergency accent; exposed `1–2dp` grid lines; zero rounded corners (`0dp`); zero shadows; dramatic oversized uppercase display type contrasting with small crisp mono metadata.
- **Motion:** Instantaneous or sharp mechanical cuts; minimal flourish.
- **Real-world analogies:** Brutalist fashion houses, indie music zines, experimental architecture portfolios, Nothing/Off-White print DNA.
- **Best-fit modes:** `Experience`, fashion/culture `Persuade`, bold editorial `Read`.
- **Platform watch-outs:** Status communication (success/error/warning) cannot rely on color alone anyway — pair with clear icons, bold text labels, and inverted surface fills.
- **Anti-patterns:** Adding soft rounded pills "just for buttons", sneaky gray drop shadows, decorative gradients.

## 10. Expressive Native Material / HIG
- **Visual grammar:** Embraces the platform's own grammar (Material 3 expressive color roles / dynamic color or crisp iOS grouped surfaces) elevated with disciplined custom typography, purposeful tonal surface stepping, intentional accent restraint, and custom micro-copy — polished native instead of untouched starter template.
- **Motion:** Native platform springs, shared-element container transforms, standard predictive back gesture physics.
- **Real-world analogies:** Google Keep/Clock/Pixel apps, Apple Reminders/Notes, Pocket Casts, Monzo (native-forward fintech).
- **Best-fit modes:** Utility `Operate`, broad-audience consumer apps, accessibility-critical tools.
- **Platform watch-outs:** "Default Material" without a real palette, typography choice, or spacing rhythm looks generic — always pin seed colors, font pairing, surface tonal steps, and shape scale explicitly.
- **Anti-patterns:** Leaving starter purple `#6750A4`, inconsistent mixes of iOS chrome inside Android apps, default untouched elevation everywhere.

## 11. Luxury Dark Editorial
- **Visual grammar:** Deep obsidian/espresso/charcoal canvas (`#0D0D0D`, `#121110`); generous dark negative space; restrained metallic/champagne/ivory/muted-gold accents; hairline `1px` rules (`rgba(255,255,255,0.12)`); high-contrast editorial serif display paired with ultra-clean wide-tracked sans labels.
- **Motion:** Slow, weighted, silk-like fades and reveals.
- **Real-world analogies:** Leica, Aesop dark campaigns, Polestar, high-end watch & hospitality apps.
- **Best-fit modes:** `Experience`, premium `Persuade`, high-ticket product showcases.
- **Platform watch-outs:** On OLED phones, slight off-black (`#0D0D0D`–`#121214`) prevents harsh halation and lets `1dp` dark-surface borders stay legible. Watch low-contrast gray captions outdoors.
- **Anti-patterns:** Cheap neon glows, loud rainbow icons, cluttered grids, chunky cartoonish corners.

## 12. Clay / Soft 3D
- **Visual grammar:** Soft pastel-tinted neutral canvas; plump inflated surfaces (`24–32dp` radius); dual inner/outer soft shadows creating tactile matte-clay depth; playful plump rounded typography; calm 2–3 pastel accents paired with strong dark ink for readability.
- **Motion:** Squishy spring bounce, subtle tilt/lift on tap.
- **Real-world analogies:** Amie-adjacent soft widgets, modern wellness/parenting apps, playful fintech onboarding cards.
- **Best-fit modes:** Onboarding, consumer `Persuade`, lightweight friendly `Operate`.
- **Platform watch-outs:** Stacking multiple inner+outer shadows hurts clarity in data-heavy lists and can slow rendering on Android; use clay treatment on hero cards/CTAs and keep dense lists flatter and crisp.
- **Anti-patterns:** Muddy dark-gray shadows on pastels, low-contrast white text on light peach/mint clay buttons, overusing clay on tiny dense chips.
