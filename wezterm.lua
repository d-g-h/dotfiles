local wezterm = require 'wezterm'

local config = {}

config.enable_tab_bar = false
config.color_scheme = 'Solarized (dark) (terminal.sexy)'
config.font = wezterm.font { family = 'Monaco', weight = 'Regular' }
-- Bold = brighter ANSI color only; never embolden glyphs
config.bold_brightens_ansi_colors = 'BrightOnly'

-- Force EVERY style (Bold, Dim/Half, Italic) to render as plain, crisp Monaco Regular
local PLAIN_MONACO_RULES = {
  {
    intensity = 'Bold',
    italic = false,
    font = wezterm.font { family = 'Monaco', weight = 'Regular' },
  },
  {
    intensity = 'Bold',
    italic = true,
    font = wezterm.font { family = 'Monaco', weight = 'Regular' },
  },
  {
    intensity = 'Half',
    italic = false,
    font = wezterm.font { family = 'Monaco', weight = 'Regular' },
  },
  {
    intensity = 'Half',
    italic = true,
    font = wezterm.font { family = 'Monaco', weight = 'Regular' },
  },
  {
    intensity = 'Normal',
    italic = true,
    font = wezterm.font { family = 'Monaco', weight = 'Regular' },
  },
}

-- Apply on startup so Bold never synthesizes before a profile keybinding
config.font_rules = PLAIN_MONACO_RULES

local RETINA = {
  font_size = 14.0,
  cell_width = 0.8,
  freetype_load_target = 'Mono',
  freetype_load_flags = nil,
  harfbuzz_features = nil,
  font_rules = PLAIN_MONACO_RULES,
}

local EXTERNAL = {
  font_size = 11.0,
  cell_width = nil,
  font = nil,
  freetype_load_target = 'Mono',
  freetype_load_flags = 'NO_HINTING|MONOCHROME',
  harfbuzz_features = { 'calt=0', 'clig=0', 'liga=0' },
  font_rules = PLAIN_MONACO_RULES,
}

local function apply_profile(window, profile_name)
  local profile = profile_name == 'RETINA' and RETINA or EXTERNAL
  local overrides = window:get_config_overrides() or {}

  overrides.font_size = profile.font_size
  overrides.cell_width = profile.cell_width
  overrides.font = profile.font
  overrides.freetype_load_flags = profile.freetype_load_flags
  overrides.freetype_load_target = profile.freetype_load_target
  overrides.harfbuzz_features = profile.harfbuzz_features
  overrides.font_rules = profile.font_rules

  window:set_config_overrides(overrides)
  window:toast_notification('WezTerm', 'Profile: ' .. profile_name, nil, 1500)
end

local function toggle_profile(window)
  local overrides = window:get_config_overrides() or {}
  local current = 'EXTERNAL'
  if overrides.font_size == RETINA.font_size and overrides.freetype_load_target == RETINA.freetype_load_target then
    current = 'RETINA'
  end
  local next_profile = current == 'RETINA' and 'EXTERNAL' or 'RETINA'
  apply_profile(window, next_profile)
end

config.keys = {
  {
    key = 't',
    mods = 'CMD|CTRL',
    action = wezterm.action_callback(function(window, pane)
      toggle_profile(window)
    end),
  },
  {
    key = 'phys:T',
    mods = 'CMD|CTRL',
    action = wezterm.action_callback(function(window, pane)
      toggle_profile(window)
    end),
  },
  {
    key = 'r',
    mods = 'CMD|CTRL',
    action = wezterm.action_callback(function(window, pane)
      apply_profile(window, 'RETINA')
    end),
  },
  {
    key = 'phys:R',
    mods = 'CMD|CTRL',
    action = wezterm.action_callback(function(window, pane)
      apply_profile(window, 'RETINA')
    end),
  },
  {
    key = 'r',
    mods = 'CMD',
    action = wezterm.action_callback(function(window, pane)
      apply_profile(window, 'RETINA')
    end),
  },
  {
    key = 'phys:R',
    mods = 'CMD',
    action = wezterm.action_callback(function(window, pane)
      apply_profile(window, 'RETINA')
    end),
  },
  {
    key = 'e',
    mods = 'CMD|CTRL',
    action = wezterm.action_callback(function(window, pane)
      apply_profile(window, 'EXTERNAL')
    end),
  },
  {
    key = 'phys:E',
    mods = 'CMD|CTRL',
    action = wezterm.action_callback(function(window, pane)
      apply_profile(window, 'EXTERNAL')
    end),
  },
  {
    key = 'e',
    mods = 'CMD',
    action = wezterm.action_callback(function(window, pane)
      apply_profile(window, 'EXTERNAL')
    end),
  },
  {
    key = 'phys:E',
    mods = 'CMD',
    action = wezterm.action_callback(function(window, pane)
      apply_profile(window, 'EXTERNAL')
    end),
  },
}

return config
