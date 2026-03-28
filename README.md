# wezterm-config

A dark, minimal WezTerm configuration with IosevkaTerm Nerd Font, vim-style pane navigation, and a purple-accented color scheme.

<!-- ![screenshot](screenshot.png) -->

## Installation

Clone this repo and symlink (or copy) `wezterm.lua` into your WezTerm config directory:

```bash
# Linux / macOS
git clone https://github.com/cyne-wulf/wezterm-config.git
ln -sf "$PWD/wezterm-config/wezterm.lua" ~/.config/wezterm/wezterm.lua

# Windows (PowerShell, run as admin)
git clone https://github.com/cyne-wulf/wezterm-config.git
New-Item -ItemType SymbolicLink `
  -Path "$HOME\.config\wezterm\wezterm.lua" `
  -Target "$PWD\wezterm-config\wezterm.lua"
```

## Overview

- **Shell** — PowerShell 7 (`pwsh`) by default, Git Bash one shortcut away
- **Rendering** — OpenGL frontend, 144 FPS, EGL preferred
- **Font** — IosevkaTerm Nerd Font at 18 pt with tightened cell width
- **Colors** — "Cloud" base scheme with a dark purple background (`#0c0b0f`) and lavender cursor
- **Window** — Borderless, zero padding, 90% opacity
- **Tab bar** — Compact native style, auto-hides with a single tab
- **Keys** — Vim-style pane navigation, tmux-style splits, numbered tab switching
- **Extras** — Kitty keyboard protocol, 10 k scrollback, bell disabled

## Customizations

### Shell

| Setting | Value |
|---|---|
| Default shell | `pwsh.exe -NoLogo` (PowerShell 7) |
| Git Bash shortcut | `Ctrl+Shift+B` opens a new tab running Git Bash |

### Rendering

| Setting | Value |
|---|---|
| `front_end` | `OpenGL` |
| `max_fps` | `144` |
| `prefer_egl` | `true` |

### Font

| Setting | Value |
|---|---|
| Family | `IosevkaTerm Nerd Font` (Regular weight) |
| Size | `18.0` pt |
| Cell width | `0.9` (slightly condensed) |

The window frame (tab bar text) also uses IosevkaTerm Nerd Font to keep everything consistent.

### Cursor

| Setting | Value |
|---|---|
| Style | `BlinkingBlock` |
| Animation FPS | `1` |
| Blink rate | `500` ms |

### Color Scheme

Built on the **Cloud (terminal.sexy)** scheme with the following overrides:

| Element | Color |
|---|---|
| Background | `#0c0b0f` (near-black purple) |
| Cursor | `#bea3c7` (lavender) |
| Window opacity | `0.9` |
| Active tab fg | `#bea3c7` |
| Inactive tab fg | `#f8f2f5` |
| Tab bar / titlebar bg | `#0c0b0f` |

### Window

| Setting | Value |
|---|---|
| Decorations | `NONE \| RESIZE` (borderless, resizable) |
| Padding | `0` on all sides |

### Tab Bar

| Setting | Value |
|---|---|
| Style | Compact (native, not fancy) |
| Auto-hide | Yes, when only one tab is open |

### Keybindings

#### Tabs

| Shortcut | Action |
|---|---|
| `Ctrl+T` | New tab |
| `Ctrl+W` | Close pane (no confirm) |
| `Ctrl+Tab` | Next tab |
| `Ctrl+Shift+Tab` | Previous tab |
| `Ctrl+1` – `Ctrl+9` | Jump to tab 1–9 |

#### Pane Splits (tmux-style)

| Shortcut | Action |
|---|---|
| `Ctrl+\` | Split horizontal |
| `Ctrl+-` | Split vertical |

#### Pane Navigation (vim-style)

| Shortcut | Action |
|---|---|
| `Alt+H` | Focus left pane |
| `Alt+J` | Focus pane below |
| `Alt+K` | Focus pane above |
| `Alt+L` | Focus right pane |

#### Pane Resize

| Shortcut | Action |
|---|---|
| `Alt+Shift+H` | Shrink left by 5 |
| `Alt+Shift+J` | Grow down by 5 |
| `Alt+Shift+K` | Grow up by 5 |
| `Alt+Shift+L` | Grow right by 5 |

#### Other

| Shortcut | Action |
|---|---|
| `Ctrl+F` | Search |
| `Copy` / `Paste` keys | System clipboard |
| `Ctrl+Shift+B` | Open Git Bash in new tab |

### Miscellaneous

| Setting | Value |
|---|---|
| Scrollback | 10,000 lines |
| Kitty keyboard | Enabled |
| Audible bell | Disabled |
| Auto-update check | Disabled |

## Customizing Colors

### Changing the base color scheme

Replace the `color_scheme` value with any scheme from the [WezTerm Color Scheme Gallery](https://wezfurlong.org/wezterm/colorschemes/index.html):

```lua
config.color_scheme = 'Catppuccin Mocha'  -- or any other scheme name
```

### Overriding individual colors

Add or modify entries in `config.colors`:

```lua
config.colors = {
  background = '#1e1e2e',
  foreground = '#cdd6f4',
  cursor_bg = '#f5e0dc',
  cursor_border = '#f5e0dc',
  -- ANSI colors
  ansi = { '#45475a', '#f38ba8', '#a6e3a1', '#f9e2af',
           '#89b4fa', '#f5c2e7', '#94e2d5', '#bac2de' },
  brights = { '#585b70', '#f38ba8', '#a6e3a1', '#f9e2af',
              '#89b4fa', '#f5c2e7', '#94e2d5', '#a6adc8' },
}
```

### Adjusting opacity

```lua
config.window_background_opacity = 0.85  -- 0.0 (transparent) to 1.0 (opaque)
```

### Matching the tab bar

When you change your background color, update the tab bar colors to match:

```lua
config.colors.tab_bar = {
  background = '#1e1e2e',          -- match your new background
  active_tab = {
    bg_color = '#1e1e2e',
    fg_color = '#cba6f7',          -- accent color for the active tab
  },
  inactive_tab = {
    bg_color = '#1e1e2e',
    fg_color = '#a6adc8',
  },
  new_tab = {
    bg_color = '#1e1e2e',
    fg_color = 'white',
  },
}

config.window_frame.active_titlebar_bg = '#1e1e2e'
```

## Switching the Font

### Changing the font family

```lua
config.font = wezterm.font('JetBrainsMono Nerd Font', { weight = 'Regular' })
```

### Adjusting size and spacing

```lua
config.font_size = 16.0   -- point size
config.cell_width = 1.0   -- 1.0 = normal, < 1.0 = tighter, > 1.0 = wider
```

### Using font variants

```lua
-- Bold
config.font = wezterm.font('IosevkaTerm Nerd Font', { weight = 'Bold' })

-- Italic
config.font = wezterm.font('IosevkaTerm Nerd Font', { italic = true })

-- Light weight
config.font = wezterm.font('IosevkaTerm Nerd Font', { weight = 'Light' })
```

### Recommended Nerd Font alternatives

| Font | Notes |
|---|---|
| `JetBrainsMono Nerd Font` | Popular, excellent ligatures |
| `FiraCode Nerd Font` | Coding ligatures, wide community |
| `CaskaydiaCove Nerd Font` | Microsoft's Cascadia Code + Nerd icons |
| `Hack Nerd Font` | Clean, no-nonsense monospace |
| `VictorMono Nerd Font` | Distinctive cursive italics |

### Updating the window frame font

Keep the tab bar font in sync with your main font:

```lua
config.window_frame = {
  font = wezterm.font({ family = 'JetBrainsMono Nerd Font', weight = 'Regular' }),
  active_titlebar_bg = '#0c0b0f',
}
```

## License

[MIT](LICENSE)
