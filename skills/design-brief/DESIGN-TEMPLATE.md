# DESIGN.md

> **Status:** Locked visual contract — read this before creating or modifying any UI, theme, or component.

## 1. Aesthetic Thesis & Mode

- **Style:** `<e.g., Neobrutalism (restrained daily-driver)>` *(optional secondary influence: `<none / e.g., warm paper canvas>`)*
- **Platform & Stack:** `<e.g., Android — Kotlin + Jetpack Compose / Flutter>`
- **Primary Mode:** `<Operate | Persuade | Read | Experience>`
- **One-Line Vibe:** `<vivid 1-sentence description of how the app should look and feel>`

## 2. References (Adopt / Drop)

| Reference | Source / Path | Adopt | Drop |
| :--- | :--- | :--- | :--- |
| `<Ref 1>` | `<URL / screenshot path / app name>` | `<concrete traits to copy>` | `<traits to exclude>` |

## 3. Color Tokens & Usage Ratio

- **Usage Ratio:** `<e.g., 70% canvas / 20% ink & structure / 10% accent>`
- **Polarity:** `<Light-first | Dark-first | Adaptive Light + Dark>`

| Token | Role | Light Hex | Dark Hex (if applicable) | Contrast / Usage Note |
| :--- | :--- | :--- | :--- | :--- |
| `bg.canvas` | App screen background | `#...` | `#...` | Primary calm backdrop |
| `bg.surface` | Card / sheet / input surface | `#...` | `#...` | — |
| `ink.primary` | Headings, body, primary icons | `#...` | `#...` | `>= 4.5:1` on canvas & surface |
| `ink.muted` | Secondary captions, hints | `#...` | `#...` | `>= 4.5:1` on canvas & surface |
| `border.strong` | Structural stroke / divider | `#...` | `#...` | — |
| `accent.primary` | Primary CTA & active highlight | `#...` | `#...` | Ink on accent: `#...` |
| `accent.secondary` | Optional secondary pop | `#...` | `#...` | — |
| `semantic.success` | Confirmation / positive | `#...` | `#...` | Never color-only; pair with icon/label |
| `semantic.warning` | Caution | `#...` | `#...` | — |
| `semantic.error` | Error / destructive | `#...` | `#...` | — |

## 4. Surface, Border & Shadow Grammar

- **Border Width:** `<e.g., 2.dp standard, 3.dp hero/CTA, 0.dp ghost text>`
- **Shadow Model:** `<e.g., Hard offset shadow — blur = 0, offset (4.dp, 4.dp), color = border.strong>`
- **Corner Radius Scale:**
  - `radius.xs`: `<dp/px>` (`<tags/chips/badges>`)
  - `radius.sm`: `<dp/px>` (`<inputs/small controls>`)
  - `radius.md`: `<dp/px>` (`<buttons/cards>`)
  - `radius.lg`: `<dp/px>` (`<sheets/dialogs>`)
- **Implementation Note:** `<e.g., Compose: custom Modifier.neoShadow(offset, color), never CardDefaults.elevatedCardElevation blur>`

## 5. Typography Hierarchy

| Role | Font Family | Weight | Size / Line Height | Notes |
| :--- | :--- | :--- | :--- | :--- |
| Display / Screen Title | `<Font>` | `<700/800>` | `<sp/px>` | — |
| Section Heading | `<Font>` | `<700>` | `<sp/px>` | — |
| Body | `<Font>` | `<400/500>` | `<sp/px>` | Comfortable reading measure |
| Label / Button | `<Font>` | `<600/700>` | `<sp/px>` | Clear tap cue |
| Numeric / Mono | `<Font / tabular>` | `<500/700>` | `<sp/px>` | Use tabular numerals for aligned metrics |

## 6. Spacing & Layout Rhythm

- **Base Grid:** `<4dp or 8dp>`
- **Screen Horizontal Padding:** `<e.g., 16.dp>`
- **Section Gap:** `<e.g., 24.dp>`
- **Card Padding:** `<e.g., 16.dp>`
- **Control Gap:** `<e.g., 12.dp>`
- **Density:** `<Compact | Balanced | Airy>`

## 7. Core Reusable Components

Build these foundational components early (in `ui/theme/` and `ui/components/` or equivalent) before assembling feature screens:

- **`<Prefix>Button`**: Primary, secondary, destructive, disabled, and pressed state behavior.
- **`<Prefix>Card`**: Border, shadow, padding, clickable press behavior.
- **`<Prefix>TextField`**: Default, focused, error, helper text styling.
- **`<Prefix>Chip` / Badge**: Active/inactive selection & status indicators.
- **`<Prefix>TopBar` & Navigation**: Bottom nav / tabs / back affordance.
- **`<Prefix>Dialog` / Sheet**: Overlay surface, scrim, primary/cancel actions.
- **Empty / Loading / Error States**: How non-happy paths still look intentionally designed.

## 8. Motion & Interaction Feel

- **Press / Tap Feedback:** `<e.g., translate (+4.dp, +4.dp) and collapse shadow to 0 on press>`
- **Transitions:** `<e.g., snappy 150–220ms ease-out / spring parameters>`
- **Reduced Motion:** Respect system reduced-motion setting; degrade gracefully to instant/fade.

## 9. Platform & Accessibility Floor

- **Touch Targets:** Minimum `48dp × 48dp` interactive area (Android) / `44pt` (iOS).
- **Contrast:** WCAG AA (`>= 4.5:1` body text, `>= 3:1` large text & critical borders).
- **Safe Areas & Scaling:** Edge-to-edge `WindowInsets`, landscape/tablet reflow, system font scaling tolerance without clipping.
- **Non-Color Signifiers:** Statuses always pair color with icon or text label.

## 10. Anti-Patterns ("Never Do")

- `<e.g., Never use default Material soft-blur elevation shadows on cards or buttons.>`
- `<e.g., Never introduce ad-hoc hex colors outside Section 3 tokens.>`
- `<e.g., Never mix competing depth models (e.g., frosted glass blur + hard offset shadow).>`
- `<e.g., Never shrink tap targets below 48dp to force denser layouts.>`
- `<e.g., Never use light text on bright pastel/neon accents without verifying contrast.>`
