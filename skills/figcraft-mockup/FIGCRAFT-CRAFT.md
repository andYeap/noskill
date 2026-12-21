# FigCraft Craft & CLI Reference

Consult this reference right before creating FigCraft layers or running headless CLI fallbacks.

## 1. Standard Viewports & Mobile Safe Zones

| Platform | Frame Size | Horizontal Padding | Top / Status Area | Bottom Nav / Gesture Bar | Min Touch Target |
| :--- | :--- | :--- | :--- | :--- | :--- |
| Android Phone | `360×800` | `16` | `24–32` status bar + `56` top bar | `64–80` bottom nav + `16–24` gesture inset | `48×48` |
| iOS Phone | `390×844` | `16` | `47–59` safe area + `44` nav bar | `64–83` tab bar / home indicator | `44×44` |
| Web Desktop | `1440×900` | `24–64` | `56–72` header | — | `40` height controls |

## 2. Translating Custom Styles Faithfully

Match `DESIGN.md` depth, stroke, and radius rules literally — never default to bland soft shadows:
- **Neobrutalism:** thick dark stroke (`2–3px`, e.g., `#111111`), hard drop shadow (`blur: 0`, `offsetX: 4`, `offsetY: 4`, `spread: 0`, same dark ink color), sharp-to-mild corners (`0–10px`), dark ink on bright yellow/mint/cyan fills.
- **Swiss Editorial Minimalism:** `1px` hairline dividers, `0px` shadows, sharp `0–4px` radii, generous whitespace carrying hierarchy instead of nested cards.
- **Tactile Bento / Soft Industrial:** `16–24px` radii, crisp `1px` border, clear hero tile anchor (avoid identical micro-tiles crowding `360px` width).
- **Retro Pixel / Handheld:** strict limited palette, `0px` radius, stepped pixel/hard drop shadow, crisp legible body text for long Indonesian labels.
- **Frosted Glass & Depth:** translucent fills over rich backdrops, `1px` bright inner/top highlight stroke, capped blur layers for mobile readability.
- **Playful Gamified / Pop-UI:** chunky `16–24px` radii, solid darker bottom-edge shadow (`blur: 0`, `offsetX: 0`, `offsetY: 4`).

## 3. Token-Efficient Batching & QA Cadence

- Prefer **`batch`** to build a whole component, variant set, or screen section in a single round-trip and clean undo step.
- Build repeated elements (buttons, cards, inputs, chips, list rows, tab bars) once on **`00 — UI Kit`** as components, then place copies with `instance.create` and swap text/visibility via `instance.setProperties`.
- Check **`screenshot`** right after finishing `00 — UI Kit`, then after every **1–2 screens** (do not wait until 10 screens are done to catch a systemic overflow or font issue).
- Give every layer a clear semantic name (e.g., `Screen / Home`, `Card / Balance`, `Button / Primary`) — skip generic `Frame 12` / `Rectangle 4`.
- Watch Indonesian copy length: button and chip labels often run longer than English equivalents; keep `sizingH` / padding forgiving so text never wraps awkwardly or clips.

## 4. Pure Headless `figcraft-cli` Fallback

Use these directly when you want guaranteed headless execution **without** disturbing an open FigCraft desktop window:

```bash
# Inspect pages, node counts, top-level frames
figcraft-cli info figcraft/app.figcraft

# Run a command script headlessly and save the output file
figcraft-cli run build.json --out figcraft/app.figcraft

# Render the whole page to PNG at 2x scale
figcraft-cli render figcraft/app.figcraft -o docs/design/page.png --scale 2

# Export frames/layers to PNG or SVG
figcraft-cli export figcraft/app.figcraft -o docs/design/ --format png --scale 2
```

## 5. Linux / Hyprland Wrapper & Upgrade Guardrail

- On Linux Wayland/Hyprland systems with hybrid Intel/NVIDIA GPUs, Vulkan (`wgpu`) may render a black window as soon as a document canvas opens (even if the Home screen initially looks fine).
- If that happens, wrap `~/.local/bin/figcraft` over `~/.local/bin/figcraft.bin` to launch native Wayland with Mesa OpenGL:
  ```sh
  #!/usr/bin/env sh
  # Avoid black document canvas on Hyprland + hybrid Intel/NVIDIA (Vulkan).
  exec env \
    WGPU_BACKEND=gl \
    __EGL_VENDOR_LIBRARY_FILENAMES=/usr/share/glvnd/egl_vendor.d/50_mesa.json \
    "$HOME/.local/bin/figcraft.bin" "$@"
  ```
- Because the wrapper sits at `~/.local/bin/figcraft`, every launch path (desktop menu, terminal, file association, and `figcraft-cli mcp` auto-launch) inherits it automatically. The running GUI process name is **`figcraft.bin`**.
- **After upgrading or reinstalling FigCraft:** updates overwrite `~/.local/bin/figcraft` with a new ELF binary. Open any `.figcraft` document once to check whether upstream/driver fixes resolved the Vulkan black canvas. If it turns black again, confirm with `file ~/.local/bin/figcraft`, move the new binary to `~/.local/bin/figcraft.bin`, and restore the wrapper script above (`chmod +x`).
- **If the wrapper ever stops working** (e.g., after a Mesa/NVIDIA driver update), re-test `WGPU_BACKEND=gl` with and without `50_mesa.json` and check logs via `RUST_LOG=warn,figcraft=info`.
