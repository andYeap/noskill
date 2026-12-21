---
name: design-brief
description: "Choose, explore, analyze, and lock in a custom UI design style and visual references before coding, then persist the contract to DESIGN.md and AGENTS.md. Use when the user specifies a visual style (neobrutalism, minimalist, retro, bento, glassmorphism, etc.), shares design references (screenshots, URLs, app names, Figma), asks to find visual references matching a mood or brief, or is undecided and wants curated design direction options (e.g., \"style desain\", \"cari referensi desain\", \"bingung pilih desain\", \"pakai referensi ini\")."
---

# Design Brief

Turn any visual taste—a pinned style, raw references, a vague mood, or a blank canvas—into a **concrete, enforceable visual contract** (`DESIGN.md` + `AGENTS.md` pointer) so every future implementation and review session obeys the exact chosen aesthetic instead of drifting back to generic defaults.

Follow the user's brief faithfully. If the user pins an aesthetic (e.g., Neobrutalism), commit to its grammar and calibrate it for real ergonomics rather than softening it into generic defaults.

---

## Step 1 — Intake & Branch Routing

Identify three facts first (ask concisely only for what is missing from context or repo docs):
1. **Target platform & stack** (e.g., Android Kotlin/Compose, Flutter, iOS SwiftUI, Web React/Next, Desktop).
2. **Product purpose & primary mode**:
   - `Operate` (app UI, dashboards, tools, trackers — clarity & repeat usability lead)
   - `Persuade` (landing pages, marketing, pricing — bold expression & action lead)
   - `Read` (docs, articles, guides — comprehension & reading comfort lead)
   - `Experience` (portfolios, showcases, galleries — artifact leads)
3. **Starting branch** — follow the matching path below:

### Branch A — Style already chosen (e.g., "neobrutalism", "Swiss minimal", "retro pixel")
1. Confirm the style name and read its entry in [`STYLE-CATALOG.md`](STYLE-CATALOG.md) if listed.
2. Ask one compact round of calibration questions:
   - **Intensity**: restrained daily-driver vs bold high-contrast statement?
   - **Temperature & polarity**: light-first, dark-first, or adaptive both?
   - **Color anchor**: any brand/favorite colors, or colors to avoid?
   - **Typography vibe**: geometric sans, neo-grotesk, chunky display, editorial serif, or monospace/pixel?
3. Optionally run `search_web` for 2–3 real-world shipped examples or visual galleries (Mobbin, Dribbble, Awwwards, Behance, Play Store/App Store, or live product sites) matching `<style> + <platform/product category>`, returning clickable URLs so the user can visually inspect spacing, contrast, and component details directly in their browser.

### Branch B — User provides references (screenshots, local images, URLs, app names, Figma)
1. Inspect every reference directly:
   - Local or uploaded images → `read_file`
   - Named apps, design systems, or URLs → `search_web` (verify actual traits rather than guessing)
2. Deconstruct each reference into concrete visual grammar:
   - **Adopt**: palette & usage ratio, surface/border/shadow grammar, corner radius, typography pairing & scale, density/spacing rhythm, component silhouettes, motion feel.
   - **Drop**: clutter, platform mismatches (e.g., web hover-only patterns on Android), brand-specific illustrations/trademarks, low-contrast text, or conflicting traits across references.
3. Present the **Adopt / Drop** breakdown and ask the user to confirm or tweak it.

### Branch C — User describes a vibe/mood and wants the agent to find references
1. Read [`STYLE-CATALOG.md`](STYLE-CATALOG.md) to pick 3 genuinely distinct candidate directions matching the described mood, audience, and mode.
2. Run `search_web` to find 2–3 real-world shipped apps, websites, public design systems, or visual showcases (e.g., Mobbin, Dribbble, Awwwards, Behance, Play Store/App Store) per direction so the user gets clickable URLs to inspect the look directly in their browser (prefer shipped products and authentic design systems over generic template lists).
3. Present the 3 options side by side with: **mood summary**, **palette ratio**, **border/shadow & radius**, **typography**, **real examples (with source links)**, and **best-fit / tradeoff** on the target platform.
4. Let the user pick one, request another round, or **mix traits** (using the mixing rule in [`STYLE-CATALOG.md`](STYLE-CATALOG.md): 1 structural grammar + at most 1 secondary accent/mood influence).

### Branch D — User is undecided / blank canvas
1. Read [`STYLE-CATALOG.md`](STYLE-CATALOG.md).
2. Unless the user asks for instant suggestions, ask at most **3 quick taste questions** in one message:
   - Who uses it & how often? (daily utility vs occasional showcase)
   - What energy feels right? (calm/warm vs sharp/editorial vs bold/playful vs dark/focused)
   - Any 1–2 apps/brands whose look they love or dislike?
3. Present **3 sharply contrasting directions** (never three minor variations of minimalism), pairing each with `search_web` clickable links to real-world visual examples (shipped apps, design systems, or Mobbin/Dribbble/Awwwards/Play Store pages) so the user can see each option immediately in their browser. For each, give a vivid one-line mental picture, palette & surface grammar, real-world analogy, clickable links, and honest platform pros/cons.
4. Iterate or mix ("palette of #1 + structure of #2") until one clear direction lands.

**Completion criterion (Step 1):** One unambiguous direction (or explicit 1-primary + 1-secondary hybrid) and any **Adopt / Drop** reference breakdown are explicitly confirmed by the user.

---

## Step 2 — Calibrate the Concrete Visual Contract

Translate adjectives ("bold", "clean", "retro", "warm") into **checkable tokens and rules**.

**Conditionally mandatory `ui-ux-pro-max` lookup** (when `<skills-dir>/ui-ux-pro-max/scripts/search.py` exists, e.g. `~/.gemini/config/skills/ui-ux-pro-max/scripts/search.py` or `~/.agents/skills/ui-ux-pro-max/scripts/search.py`):
- **Run automatically** if **either** condition holds:
  1. The user has **not** supplied final hex colors and font pairings yet → run `python3 <skills-dir>/ui-ux-pro-max/scripts/search.py "<query>" --domain <style|color|typography|ux>` (or `--design-system` without `--persist`) to ground options instead of guessing.
  2. The target stack is supported (e.g., `jetpack-compose`, `flutter`, `react-native`, `swiftui`, `nextjs`, `react`, `vue`, `svelte`, `html-tailwind`, `shadcn`) → run 1 targeted `--stack <stack>` query so verified stack best practices feed into `DESIGN.md`'s Platform & Component rules.
- **Skip** only when the user already provided a complete final brand kit (exact hex palette + font pairing) AND no supported stack lookup is needed.

Then calibrate every contract item:

1. **Color tokens & ratio** (exact hex values): canvas/background, elevated surface, primary & muted ink, border color, 1 primary accent (+ optional secondary), semantic states (success, warning, error, info), and usage ratio (e.g., 70% neutral canvas / 20% ink & structure / 10% accent).
2. **Surface, border & shadow grammar**: exact stroke widths (`0`, `1dp`, `2dp–3dp`), shadow model (hard offset `blur=0`, flat hairline, or soft blur elevation), and corner radius scale (`0`, sharp `4–8dp`, rounded `12–16dp`, pill).
3. **Typography hierarchy**: display/headline/body/label/mono font families, weight contrast, size scale, line-height, and tabular numerals if showing numbers/prices/metrics.
4. **Spacing, density & layout rhythm**: base grid (`4dp` or `8dp`), screen horizontal padding, card padding, gap scale, and density target (compact vs airy).
5. **Core component grammar**: how buttons, cards, text inputs, chips/tags, top bar, bottom nav/tab bar, dialogs/sheets, and empty/error states express this exact style.
6. **Motion & tactile feel**: press/tap feedback (e.g., Neobrutalism button shifts into its offset shadow and flattens it), transition curve/duration, and reduced-motion respect.
7. **Platform & accessibility floor**:
   - Mobile/Android: minimum `48dp` touch targets, WCAG AA contrast (`>= 4.5:1` body text, `>= 3:1` large text/UI strokes — check bright accents with dark ink!), edge-to-edge safe areas (`WindowInsets`), font-scaling tolerance, and concrete framework implementation note (e.g., custom `drawBehind` / `Modifier.neoShadow()` instead of Material blur `elevation` in Compose; `BoxShadow(blurRadius: 0)` in Flutter).
   - Web: keyboard focus rings, responsive breakpoints, prefers-reduced-motion.
8. **Explicit Anti-Patterns ("Never Do")**: concrete defaults that break the chosen style (e.g., "Never use Material `CardDefaults.elevatedCardElevation` soft blur shadows", "Never introduce random gradients outside tokens").

**Optional pre-lock visual check:** If the user wants to *see* or *experience* the style before locking Step 3 (default to web research or FigCraft over generating images to save tokens — only generate images if the user explicitly asks):
- **Quick visual check (web research):** Run targeted `search_web` queries for clickable live visual references (shipped apps, Play Store/App Store listings, Mobbin, Dribbble, Behance, or Awwwards matching `<style> + <platform>`) so the user can inspect concrete visuals directly in their browser with minimal token cost.
- **Interactive UI Kit & screen mockups:** Hand off to the **`figcraft-mockup`** skill (choose **live** canvas or **headless** render) to build and refine real editable mockups in FigCraft, then sync tweaks back into `DESIGN.md`.
- **Device/code check (`prototype`):** Build a throwaway 1-screen `prototype` (Home + button + card + input) on a `prototype/<style-name>` branch to test live gestures/behavior on emulator or browser, then fold refinements back into the tokens.

**Completion criterion (Step 2):** Concrete token draft, platform guardrails, and anti-patterns are reviewed and approved by the user.

---

## Step 3 — Lock Into Repo & Wire Into the Workflow

1. Show a short summary of files to create/edit and confirm before writing.
2. Read [`DESIGN-TEMPLATE.md`](DESIGN-TEMPLATE.md) and write **`DESIGN.md`** at the repo root containing every calibrated token, component rule, reference Adopt/Drop list, platform rule, and anti-pattern. Keep **`DESIGN.md`** as the single source of truth — do not also persist a separate `design-system/*/MASTER.md` (via `ui-ux-pro-max --persist`) unless the user explicitly asks.
3. Wire a concise **context pointer** into the repo's agent-instruction file (if `CLAUDE.md` exists, edit it; else if `AGENTS.md` exists, edit it; if neither exists, ask the user which one to create — do not create both):
   ```markdown
   ### UI & Design System

   All screens, components, and UI states MUST follow the visual style and tokens in `DESIGN.md`. Read `DESIGN.md` before building or modifying any UI, and enforce its "Never Do" rules during review.
   ```
   Update in place if a `### UI & Design System` block already exists.
4. If `docs/adr/` exists in the repo, offer to save a short ADR (e.g., `docs/adr/XXXX-visual-design-system.md`) capturing the chosen aesthetic, key rationale, and rejected alternatives.
5. Close with concrete next-step pointers:
   - Want to build and "feel" the UI Kit and screens visually before coding? Run **`figcraft-mockup`** (live canvas or headless).
   - In **`/to-spec`** and **`/to-tickets`**, recommend scheduling an early foundational ticket for **Theme tokens + core reusable components** (e.g., `ui/theme/` and `ui/components/`) before feature screens.
   - During **`/implement`**, sessions automatically read `AGENTS.md` → `DESIGN.md`, and **`/code-review`** checks compliance on its Standards axis.
   - For post-build visual QA and tuning, mention **`impeccable`** commands (`critique`, `audit`, `polish`, `bolder`, `quieter`, `animate`, `adapt`) when installed.

**Completion criterion (Step 3):** `DESIGN.md` is written, the `AGENTS.md`/`CLAUDE.md` pointer is wired (or user declined), optional ADR handled, and next workflow steps stated clearly.
