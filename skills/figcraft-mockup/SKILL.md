---
name: figcraft-mockup
description: "Build, edit, audit, and export UI kits and interactive app screen mockups in FigCraft via MCP or figcraft-cli in either live (desktop canvas) or headless (background render) mode, then sync visual tweaks back to DESIGN.md. Use when the user asks to mock up screens or a UI kit in FigCraft, edit an existing .figcraft file, or run FigCraft live/headless (e.g., \"buat di figcraft\", \"mockup figcraft\", \"figcraft live\", \"figcraft headless\", \"UI kit figcraft\", \"edit file figcraft\")."
---

# FigCraft Mockup

Turn `DESIGN.md` (or an existing brief / `.figcraft` file) into an editable **UI Kit + interactive screen mockups** in FigCraft, inspect every rendered frame visually, export 2x PNG blueprints to `docs/design/`, and keep `DESIGN.md` as the single source of truth before coding.

---

## Step 1 — Mode Selection (`Live` vs `Headless`) & Context Load

1. **Confirm mode** (ask once if the user did not specify):
   - **Live mode** (watch and tweak directly on the FigCraft canvas):
     - Check if desktop FigCraft is running (`pgrep -x figcraft.bin || pgrep -x figcraft`).
     - If not running, launch it via **`~/.local/bin/figcraft`** (or a Mesa OpenGL wrapper if running on Linux Wayland/Hyprland + hybrid GPUs; see Section 5 of [`FIGCRAFT-CRAFT.md`](FIGCRAFT-CRAFT.md)), or ask the user to open FigCraft from the app launcher.
     - Remind the user to confirm **Preferences → AI Agents** is enabled in FigCraft so MCP attaches to the open window.
     - Verify attachment with **`inspect_ui`**:
       - When attached to the live desktop window, `backend` is `null` (not `"headless"`).
       - If the user requested **Live mode** but `inspect_ui` reports `"backend": "headless"`, **stop and tell the user** instead of silently continuing headless — check whether desktop FigCraft is running via `~/.local/bin/figcraft`, **Preferences → AI Agents** is enabled, or the MCP server needs reconnect/restart. (If a black canvas appears on Linux/Hyprland after a FigCraft upgrade, see Section 5 of [`FIGCRAFT-CRAFT.md`](FIGCRAFT-CRAFT.md).)
   - **Headless mode** (fast background session, no desktop window):
     - The `figcraft` MCP server automatically runs headless (scoped to its configured CLI roots) when FigCraft desktop is closed or AI agents is toggled off.
     - If the user currently has FigCraft desktop open and wants to keep it undisturbed, either ask them to toggle AI agents off / close the window, or drive headless **`figcraft-cli`** (`run`, `render`, `export`) directly.
2. **Check active file roots (`agent_folders`) & load design context:**
   - Always call **`agent_folders`** to read the active `read_folder` and `write_folder`. Live Mode enforces the desktop app's own agent folder (e.g., `~/Documents/ArtCraft/Agents/FigCraft`), while Headless Mode uses the MCP CLI roots — never assume the current repo is writable.
   - Read **`DESIGN.md`** at the repo root if present. If missing, read any spec/brief, and suggest running `design-brief` first when visual style and tokens are still undecided.
   - If modifying an existing `.figcraft` file (e.g., `<repo>/figcraft/<name>.figcraft`), check whether it lives inside `read_folder`. If it is outside `read_folder`, copy it into `<read_folder>/<repo-name>/` first, open that staged copy via `open_file`, inspect its pages via `inspect_document`, and copy the saved result back to the repo in Step 4.

**Completion criterion (Step 1):** Mode (`Live` or `Headless`) is confirmed, connection is verified, and `DESIGN.md` / existing `.figcraft` state is loaded.

---

## Step 2 — Confirm Scope, Viewport & Page Plan

Confirm with the user before drawing:
1. **Viewport size** (default Android: `360×800`, iOS: `390×844`, Web desktop: `1440×900`).
2. **Page layout:**
   - **`00 — UI Kit`**: color tokens, typography scale, spacing/radius samples, and reusable components with variants (`Button`, `Card`, `TextField`, `Chip`, `TopBar`, `BottomNav`, `Dialog`, empty/error states).
   - **`01 — Screens`**: agreed app screens assembled from component instances (`instance.create` + `instance.setProperties`) with auto-layout, realistic domain copy (never Latin placeholder), and optional prototype flow links.
3. **File paths:** native source at `figcraft/<name>.figcraft`, PNG exports at `docs/design/`.

**Completion criterion (Step 2):** Viewport, exact screen list, and output paths are confirmed.

---

## Step 3 — Build, Self-Audit & Visual QA

1. Read [`FIGCRAFT-CRAFT.md`](FIGCRAFT-CRAFT.md) before creating layers.
2. Align FigCraft's built-in design checks to `DESIGN.md` via `run_command` → `design.configure` (grid, radii, brand color).
3. Build **`00 — UI Kit`** first using `batch` calls (one logical group/component per undo step). Create reusable components once with `component.create` and combine states with `component.combineVariants`.
4. Visually inspect the UI Kit using `screenshot` + `read_file`. Fix clipping, spacing, contrast, or style drift before moving to screens.
5. Build **`01 — Screens`** from UI Kit instances via `batch` calls (`instance.create` + `instance.setProperties`), keeping auto-layout clean so resizing works naturally.
6. Run `design.audit` (and `design.fix` for safe mechanical issues), then capture `screenshot` PNGs of the screens and inspect them via `read_file` to catch text clipping, overlap, low contrast, missing states, or violations of `DESIGN.md`.

**Completion criterion (Step 3):** Every agreed component and screen passes visual screenshot inspection and `design.audit` has no unresolved high-severity issues.

---

## Step 4 — Save, Export, Iterate & Sync Back to `DESIGN.md`

1. **Save & export (repo-agnostic staging rule):**
   - Check `write_folder` from `agent_folders`:
     - If the current repo lives inside `write_folder`, call `save_file` directly to `<repo>/figcraft/<name>.figcraft` and `export` 2x PNG renders of the UI Kit and each screen to `<repo>/docs/design/`.
     - If the current repo is **outside** `write_folder` (for example, Live Mode confined to `~/Documents/ArtCraft/Agents/FigCraft`), save and export into `<write_folder>/<repo-name>/` first, then copy the `.figcraft` file and exported PNGs back into `<repo>/figcraft/` and `<repo>/docs/design/`. That way switching repos works without editing `mcp_config.json`.
2. **In Live mode:** invite the user to inspect, tweak, or leave comments directly on the canvas; handle feedback threads via `comment.list` / `wait_for_changes` (fix → reply → resolve).
3. **Sync final tweaks back to `DESIGN.md`:** if colors, radii, borders, shadows, typography, or spacing changed during mockup iteration, update `DESIGN.md` to match the final approved canvas, and record the `.figcraft` source path plus `docs/design/*.png` exports inside `DESIGN.md`.
4. Close with next-step pointers: `/to-spec` → `/to-tickets` (start with a foundational Theme & Core Components ticket matching `00 — UI Kit`) → `/implement` → `/code-review`.

**Completion criterion (Step 4):** `.figcraft` file is saved, PNG exports exist in `docs/design/`, and `DESIGN.md` reflects the approved final canvas.
