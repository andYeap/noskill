# UI, Mobile Layout & Accessibility Reference

Read together with `SKILL.md` whenever building, editing, or auditing any web, desktop, or mobile interface.

---

## 1. Design Read & Liveliness Toolkit

Removing slop leaves a void. Before building UI, declare one **Design Read** line and three binary-checkable dials:

> Reading this as: `<page/screen kind>` for `<audience>`, in a `<visual language>` style, dial `ENERGY <1-3> / RHYTHM <1-3> / MOTION <1-3>`.

| Dial | 1 (Calm) | 2 (Balanced) | 3 (Bold) | What It Governs |
| :--- | :--- | :--- | :--- | :--- |
| **ENERGY** | Linear, GOV.UK | Stripe, Vercel | Awwwards, agency | Visual punch |
| **RHYTHM** | Uniform grid | Consistent with breaks | Asymmetric, mixed | Section variation |
| **MOTION** | Hover/press states only | Transitions, reveals | Choreography, scroll | Motion budget |

- **Direction exists (`DESIGN.md` or user brief):** infer dials from it (or read explicit `Dial: ENERGY X / RHYTHM Y / MOTION Z`).
- **Direction ambiguous:** ask **one** decisive question (e.g., *"Closer to calm/minimal or bold/expressive?"*).
- **No direction & cannot ask:** label output **`"draft without direction"`** and use honest default dials **`ENERGY 1 / RHYTHM 1 / MOTION 1`**. Never silently ship a sterile neutral default as final.

**Five Liveliness Levers:**
1. **One focal point per screen** — everything else defers to it.
2. **Hierarchical contrast** — deliberate size, weight, and color steps.
3. **Whitespace as structure** — intentional separation and rhythm, not leftover gaps.
4. **One deliberate accent** — used at the key moment (zero is sterile; everywhere is slop).
5. **Identity motif** — one specific repeated gesture, border/shadow grammar, or typographic voice.

*Core swap test:* if swapping the logo and product name makes the design belong to anyone, rework it.

---

## 2. Tier 1 — Hard Gates (Absolute, No Exceptions)

- **R-02 Dash Ban:** follow the Unified Dash Rule in `SKILL.md` (zero `—`/`–` in UI text).
- **R-03 Mobile Responsiveness:** distinct mobile layout, zero horizontal overflow, no clipping, comfortable nav, proper touch targets (see Section 5 below).
- **R-17 Data & Numbers:** no invented stats (`10K+ Users`, `99.9% Uptime`, `+12% this week`). Real data, `[REAL DATA]`, or omit.
- **R-18 Testimonials:** no AI avatars, random names/titles, or fictional reviews. Omit the section if no real testimonials exist.
- **R-23 Asset Clarification & Honest Placeholders:** confirm before generating final logos, avatars/photos, stats, testimonial identities, or nav structure. If unable to ask, use obvious placeholders (`[LOGO]`, initial avatars, `[REAL DATA]`).
- **R-24 Navigation:** every nav link must lead to a real destination (or be explicitly labeled "Coming soon").
- **R-25 Color Contrast (WCAG AA):** normal text `>= 4.5:1`, large text (`18px+`) `>= 3:1`, non-text UI boundaries/icons/focus rings/chart edges `>= 3:1` (WCAG 1.4.11). Test worst spots over images/gradients (add scrim or solid backing). **Never eyeball grey pairs** — run `scripts/contrast-check.py`!
- **R-26 Interactive Elements:** every button, link, dropdown, tab, modal, toggle, and form performs a real action (scroll, open/close with Escape, toggle state, submit with feedback, real URL/`mailto:`), or is removed (or labeled "Coming soon" with `// TODO`).
- **R-27 UI States:** every data view ships **empty**, **loading**, and **error** states that explain *why* and the *next action* (not bare spinners or `"No data available"`).
- **R-28 FAQ:** product-specific real questions only; omit generic template FAQs.
- **R-32 Keyboard Accessibility:** logical Tab/Shift+Tab order matching visual order, Enter/Space activation, Escape closes dialogs/modals, **visible focus ring (`>= 3:1`) in every theme**. Never set `outline: none` / `outline: 0` without a replacement `:focus-visible` style.
- **R-33 No External Patch Scripts:** build UI/theme features directly in source, never via `.py`/`.js` scripts doing `str.replace` on source/CSS.
- **R-34 Every Shipped Theme Works:** if a light/dark toggle exists, verify colors, contrast, focus rings, and layout in **both** modes.
- **R-35 Verify Before Delivery:** build/run the app, check console errors, click through every control, check mobile breakpoints and zoom, and record evidence element by element. For static mockups/chat-only code, explicitly state it could not be run and verify by code/screenshot inspection.
- **R-36 No Fabricated Claims:** no invented compliance/security/performance claims (`SOC 2 compliant`, `300% faster`) without evidence.
- **R-37 Direction Required:** load `DESIGN.md` / user brief before building; surface conflicts with named slop rules and ask keep/drop; record owner's override.
- **R-38 Real Content or Honest Placeholder:** no realistic-looking fake data (`John Doe`, `johndoe@example.com`, `"Let's build something"`). Use honest placeholders (`Your Name`, `email@example.com`, `[REAL DATA]`).

### Contrast Checker (Never Guess AA)
Run the bundled script whenever checking pairings:
```bash
python3 <anti-slop-skill-dir>/scripts/contrast-check.py "#FFFFFF" "#777777"
```
**WCAG 2.x formula (fallback):** `(L1 + 0.05) / (L2 + 0.05)` where `L = 0.2126*R + 0.7152*G + 0.0722*B` on linearized channels (`c <= 0.03928 ? c/12.92 : ((c+0.055)/1.055)^2.4`).

| Pairing (text on bg) | Ratio | Normal (4.5) | Large (3.0) |
| :--- | :---: | :---: | :---: |
| Black / white | 21.00 | Pass | Pass |
| White on `#333333` | 12.63 | Pass | Pass |
| White on `#666666` | 5.74 | Pass | Pass |
| `#777777` on white | 4.48 | Fail | Pass |
| White on `#888888` | 3.54 | Fail | Pass |
| White on `#999999` | 2.85 | Fail | Fail |
| `#555555` on black | 2.82 | Fail | Fail |

---

## 3. Tier 2 — Purpose-Gates (Allowed With Written Reason & Dose Caps)

Each technique is allowed **only** when tied to brand identity, hierarchy, or UX — write the one-line reason down:

- **R-01 Color & Gradients:** no default blue-purple/cyan-pink/rainbow gradients, neon/pastel blocks, or radial orbs.
- **R-04 Icons & Emoji:** no default sparkle/star/magic/lightning/robot icons, uniform thin-stroke Lucide-style import without design reason, or **decorative emoji** scattered in headings/bullets/buttons. Use relevant marks or none.
- **R-06 Typography:** no large monospace purely for "terminal" vibe, extreme wide-tracked uppercase labels, or unconsidered default picks (`Inter`/`Geist`/`Space Grotesk`/`JetBrains Mono` are valid *when reasoned*).
- **R-07 Background:** no default grid squares, blueprint lines, graph paper, or dot patterns unless identity-driven.
- **R-08 Button Arrows:** no `→`/`↗` stamped on every button; keep only where direction helps.
- **R-09 Badges & Status Dots:** no decorative capsule badges (`"AI Powered"`, `"Beta"`, `"New"`), no pill+border+glow+dot+uppercase stack, no **eyebrow pill above H1** duplicating the headline, and no pulsing status dots marking nothing real.
- **R-10 Glassmorphism (Dose Cap):** blur/backdrop-filter on **max 1–2 elements**, never navbar + cards + modals + sidebar all at once.
- **R-12 Shadow:** selective elevation marker only (or explicit style grammar in `DESIGN.md`, e.g., hard offset shadows in Neobrutalism); never float everything generically.
- **R-13 Glow (Dose Cap):** focus accent on **max 1–2 elements**, never across cards + buttons + badges + borders + bg.
- **R-14 Feature Cards:** avoid copy-paste identical icon cards; vary weight/treatment to match hierarchy.
- **R-19 Animations:** clear UX purpose matching declared `MOTION` dial; no stacked Fade Up + Float + Scale + Bounce or endless decorative loops.
- **R-22 Illustrations:** no generic Undraw/Storyset/3D blobs; use product-connected visuals, real screenshots, or none.

---

## 4. Tier 3 — Quality Locks & App/Dashboard Anti-Slop

- **R-05 Layout & Rhythm:** no template landing sequence (Hero + 3 cards + Trusted By logo bar + 3-step How It Works + 3-tier Pricing highlighting middle + 4-col footer), no unmotivated bento mosaic, no fake terminal hero, no uniform centered-title-plus-card-grid rhythm contradicting `RHYTHM`.
- **R-11 Border Radius:** consistent design-system scale; never pill-shape everything.
- **R-15 CTAs:** action-specific (`"Create Account"`, `"Export CSV"`), never generic (`"Get Started"`, `"Learn More"`, `"Try Now"`, `"Explore"`, `"Discover"`).
- **R-16 Buzzwords:** cut `"AI Powered"`, `"Seamless"`, `"Revolutionary"`, `"Cutting Edge"`, `"Next Generation"`, `"Effortless"`, etc.
- **R-20 Visual Identity:** specific palette, reasoned typeface, unique composition.
- **R-21 Dark Mode:** justify dark default by product/brand; otherwise build a working light/dark toggle now (never defer requested modes).
- **R-29 Color Palette:** max **2–3 core colors + 1 accent** (neutrals excluded) unless `DESIGN.md` defines a full system.
- **R-30 No Unrequested Cloning:** do not copy Linear/Vercel/Stripe/Notion/Apple overall identity unless explicitly asked.
- **R-31 Write the Reason:** state a one-line reason for every major decision (color, layout, type, spacing, cards, icons/illustrations).

**App & Dashboard Tells:**
- **Default dashboard shell** (sidebar + top bar + 4 stat cards + chart + table): build hierarchy around the single job/decision the user makes on that screen.
- **Stat cards with invented deltas**, **filler activity feeds** (`"Sarah Chen updated a doc"`), **charts without a question** in the title, **generic table columns** (`Name/Status/Date/Actions`), **realistic filler values** (`John Doe`), and **generic empty/loading states** (`"No data available"`): tie every element to real data/actions or honest placeholders.

**Color-Only Feedback (Accessibility):** always pair status colors (error/success/warning) with an icon, text label, or pattern — never hue alone.

---

## 5. Mobile & Responsive Reflow

Mobile is a **distinct layout**, not squeezed desktop:
- **Multi-state breakpoints (content-driven):** set breakpoints where content breaks (not device lists). Define **at least three states** (phone stack → tablet/small-laptop 2-col → desktop grid) so `600–1024px` is never an awkward stretched stack or cramped grid. Never bolt mobile rules on as a tiny trailing patch.
- **Scale & Sizing:** smaller type/padding/gap register on mobile (use `clamp()` fluid type; never fixed desktop px/96–128px padding). Avoid `100vh` slabs (use `auto` or `dvh`).
- **Grids & Overflow:** collapse side-by-side columns, use `minmax()`/`auto-fit`/`min-width: 0`/`flex-wrap`/`max-width: 100%`. Zero horizontal scroll leak. Do not hide overflow bugs with `overflow: hidden` that clips text/controls.
- **Touch Targets (Reconciled):** minimum **`44×44 px` (Web / iOS)** and **`48×48 dp` (Android)** interactive hit area, with clear gap spacing between adjacent controls so thumbs do not mis-tap.
- **Hover-Only Controls:** every hover menu/tooltip/reveal needs a tap equivalent and visible `:active`/pressed feedback.
- **Mobile Navigation:** collapse desktop nav row into bottom nav or labeled menu (no bare mystery hamburger). Reserve bottom-nav/safe-area inset padding so fixed bars never cover the last list item or submit button. Keep sticky headers compact.
- **Zoom & On-Screen Keyboard:** text must resize to **200% without clipping**; focused mobile inputs must scroll into view above the keyboard with adequate bottom padding.

---

## 6. Delivery Gate (Mandatory PASS/FAIL Report)

Include a concise PASS/FAIL report before delivering UI work, backing every `PASS` with concrete evidence (fix any `FAIL` first):

- **Hard Gate (all must PASS):** R-02 (no `—`/`–`), R-03 (mobile reflow, overflow, targets `44px`/`48dp`), R-17/R-18/R-36/R-38 (no fabrication), R-23 (asset confirmation/placeholders), R-24/R-26 (real nav & controls), R-25 (verified AA + 3:1 non-text contrast), R-27 (empty/loading/error states with cause & action), R-28 (relevant FAQ only), R-32 (keyboard + visible 3:1 focus ring), R-33 (no patch scripts), R-34 (all shipped themes work), R-35 (built/run + recorded click-through or explicit static-inspection note), R-37 (direction loaded or labeled draft `1/1/1`).
- **Purpose-Gate (reason written + dose caps):** R-01, R-04 (no decorative emoji), R-06, R-07, R-08, R-09 (no H1 eyebrow pill / decorative pulsing dots), R-10 (glass <= 2), R-12, R-13 (glow <= 2), R-14, R-19 (matches MOTION dial), R-22.
- **Liveliness:** Design Read declared, dials explicit & matched, 1 focal point/screen, structural whitespace, 1 deliberate accent, identity motif.
- **Quality Locks & Mobile/A11y:** C-1..C-5, R-05 (matches RHYTHM dial), R-11, R-15, R-16, R-20, R-21, R-29, R-30, R-31, non-color-only feedback, 3+ responsive states, 200% zoom & keyboard-safe inputs, bottom-nav safe-area padding.
