# WispUI Studio

A free, zero-cost web-based **Roblox GUI builder and FrameWisp-style effect studio**. Design native Roblox UI elements visually, attach tag-driven animations and interactions with live sliders, test everything in **Play Mode**, and export clean **Luau** or **.rbxmx** XML directly into Roblox Studio.

## Features

- **Visual Canvas & Viewport Presets**: Switch between Desktop (16:9), Tablet, and Mobile views with snap-to-grid guides.
- **Native Roblox Instances**: `Frame`, `TextButton`, `TextLabel`, `ScrollingFrame`, `ImageLabel`, and pre-built `Shop Panel` / `HUD Bar` templates.
- **FrameWisp-Style Effect Tags (Live Preview + Sliders)**:
  - `_smooth` — Springy hover & press scale feedback
  - `_magnet` — Cursor/touch magnetic pull toward the pointer
  - `_glint` / `_gleam` — Diagonal shine sweep across buttons on hover or loop
  - `_swing` — Snap-in rocking tilt animation when a panel opens
  - `_cascade` — Staggered entrance animation for child buttons/items
  - `_pixels` — Subtle animated mosaic shimmer overlay
  - `_lean` — Smooth hover tilt rotation
  - `_jump` — Bouncy vertical hop on hover/click
- **Action & Data Tags**:
  - `_open:PanelName` — Opens a target `_panel`
  - `_close` — Hides the parent `_panel`
  - `_toggle:PanelName` — Toggles a target `_panel`
  - `_panel` — Marks a Frame as a closable window
  - `{PlayerName}` / `{Coins}` — Dynamic data placeholders
- **One-Click Export**:
  - Copy or download the generated **UI Builder Luau script** (with `UICorner`, `UIStroke`, `UIGradient`, and `UDim2.fromScale`)
  - Copy or download the standalone **`WispEffects.client.lua`** runtime script
  - Download as **`.rbxmx`** XML to drag straight into Roblox Studio's `StarterGui`

## Usage

1. Open `index.html` in any browser (or enable **GitHub Pages** in repository settings to host it live for free).
2. Add or select UI elements in the left **Hierarchy / Palette** panel.
3. Customize appearance and toggle **Wisp Effects** in the right **Inspector** panel.
4. Click **Play Mode** in the top bar to test every animation and button interaction live.
5. Click **Export** to grab your Luau code or `.rbxmx` file.

## Tag Reference

| Tag | Category | Effect |
| --- | --- | --- |
| `_smooth` | Motion | Springy hover/press scale |
| `_magnet` | Motion | Subtle cursor pull |
| `_glint` | Visual | Diagonal shine sweep on hover |
| `_gleam` | Visual | Continuous looping shine sweep |
| `_swing` | Motion | Snap-in rock/tilt when opened |
| `_cascade` | Motion | Staggered entrance for children |
| `_pixels` | Visual | Mosaic shimmer overlay |
| `_lean` | Motion | Hover tilt rotation |
| `_jump` | Motion | Bouncy hop on click/hover |
| `_panel` | Action | Marks a closable panel |
| `_open:Name` | Action | Opens panel named `Name` |
| `_close` | Action | Closes nearest ancestor `_panel` |
| `_toggle:Name` | Action | Toggles panel named `Name` |

## License

MIT License — Free to use, modify, and share.
