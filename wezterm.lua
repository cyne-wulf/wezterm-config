local wezterm = require 'wezterm'
local act = wezterm.action
local config = wezterm.config_builder()

-- Shell: PowerShell 7
config.default_prog = { 'pwsh.exe', '-NoLogo' }

-- Rendering
config.front_end = 'OpenGL'
config.max_fps = 144
config.prefer_egl = true

-- Font: Iosevka Term Nerd Font (SS14-style, closest to vimichael's custom Iosevka)
config.font = wezterm.font('IosevkaTerm Nerd Font', { weight = 'Regular' })
config.font_size = 18.0
config.cell_width = 0.9

-- Cursor
config.default_cursor_style = 'BlinkingBlock'
config.animation_fps = 1
config.cursor_blink_rate = 500

-- Color scheme: Cloud base with dark purple overrides
config.color_scheme = 'Cloud (terminal.sexy)'
config.window_background_opacity = 0.9
config.colors = {
  background = '#0c0b0f',
  cursor_border = '#bea3c7',
  cursor_bg = '#bea3c7',
  tab_bar = {
    background = '#0c0b0f',
    active_tab = {
      bg_color = '#0c0b0f',
      fg_color = '#bea3c7',
      intensity = 'Normal',
      underline = 'None',
      italic = false,
      strikethrough = false,
    },
    inactive_tab = {
      bg_color = '#0c0b0f',
      fg_color = '#f8f2f5',
      intensity = 'Normal',
      underline = 'None',
      italic = false,
      strikethrough = false,
    },
    new_tab = {
      bg_color = '#0c0b0f',
      fg_color = 'white',
    },
  },
}

-- Window frame
config.window_frame = {
  font = wezterm.font({ family = 'IosevkaTerm Nerd Font', weight = 'Regular' }),
  active_titlebar_bg = '#0c0b0f',
}

-- Window: borderless, no padding
config.window_decorations = 'NONE | RESIZE'
config.window_padding = { left = 0, right = 0, top = 0, bottom = 0 }

-- Tab bar: compact, hidden when solo
config.use_fancy_tab_bar = false
config.hide_tab_bar_if_only_one_tab = true

-- Kitty keyboard protocol
config.enable_kitty_keyboard = true

-- Scrollback & misc
config.scrollback_lines = 10000
config.check_for_updates = false
config.audible_bell = 'Disabled'

-- Key bindings
config.keys = {
  -- Tabs
  { key = 't', mods = 'CTRL',       action = act.SpawnTab 'CurrentPaneDomain' },
  { key = 'w', mods = 'CTRL',       action = act.CloseCurrentPane { confirm = false } },
  { key = 'Tab', mods = 'CTRL',     action = act.ActivateTabRelative(1) },
  { key = 'Tab', mods = 'CTRL|SHIFT', action = act.ActivateTabRelative(-1) },

  -- Jump to tab by number
  { key = '1', mods = 'CTRL', action = act.ActivateTab(0) },
  { key = '2', mods = 'CTRL', action = act.ActivateTab(1) },
  { key = '3', mods = 'CTRL', action = act.ActivateTab(2) },
  { key = '4', mods = 'CTRL', action = act.ActivateTab(3) },
  { key = '5', mods = 'CTRL', action = act.ActivateTab(4) },
  { key = '6', mods = 'CTRL', action = act.ActivateTab(5) },
  { key = '7', mods = 'CTRL', action = act.ActivateTab(6) },
  { key = '8', mods = 'CTRL', action = act.ActivateTab(7) },
  { key = '9', mods = 'CTRL', action = act.ActivateTab(8) },

  -- Pane splits (tmux-style)
  { key = '\\', mods = 'CTRL',      action = act.SplitHorizontal { domain = 'CurrentPaneDomain' } },
  { key = '-',  mods = 'CTRL',      action = act.SplitVertical   { domain = 'CurrentPaneDomain' } },

  -- Pane navigation (vim-style, Alt avoids shell conflicts)
  { key = 'h', mods = 'ALT',        action = act.ActivatePaneDirection 'Left' },
  { key = 'j', mods = 'ALT',        action = act.ActivatePaneDirection 'Down' },
  { key = 'k', mods = 'ALT',        action = act.ActivatePaneDirection 'Up' },
  { key = 'l', mods = 'ALT',        action = act.ActivatePaneDirection 'Right' },

  -- Pane resize
  { key = 'H', mods = 'ALT|SHIFT',  action = act.AdjustPaneSize { 'Left',  5 } },
  { key = 'J', mods = 'ALT|SHIFT',  action = act.AdjustPaneSize { 'Down',  5 } },
  { key = 'K', mods = 'ALT|SHIFT',  action = act.AdjustPaneSize { 'Up',    5 } },
  { key = 'L', mods = 'ALT|SHIFT',  action = act.AdjustPaneSize { 'Right', 5 } },

  -- Search
  { key = 'f', mods = 'CTRL',       action = act.Search 'CurrentSelectionOrEmptyString' },

  -- Copy/paste
  { key = 'Copy',  mods = 'NONE',   action = act.CopyTo 'Clipboard' },
  { key = 'Paste', mods = 'NONE',   action = act.PasteFrom 'Clipboard' },
}

-- Git Bash as alternative (Ctrl+Shift+B to open bash tab)
table.insert(config.keys, {
  key = 'b', mods = 'CTRL|SHIFT',
  action = act.SpawnCommandInNewTab {
    args = { 'C:/Program Files/Git/bin/bash.exe', '-l' },
  },
})

return config
