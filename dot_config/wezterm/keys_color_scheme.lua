local common = require("common")
local wezterm = require("wezterm")

local get_color_schemes = function()
  local color_schemes = {
    "Catppuccin Frappé (Gogh)",
    "Catppuccin Macchiato (Gogh)",
    "Catppuccin Mocha (Gogh)",
    "Dracula (Gogh)",
    "Everblush (Gogh)",
    "Everforest Dark Hard (Gogh)",
    "Gruvbox Dark (Gogh)",
    "Jellybeans (Gogh)",
    "Kanagawa (Gogh)",
    "Kanagawa Dragon (Gogh)",
    "Monokai Pro (Gogh)",
    "Monokai Pro Ristretto (Gogh)",
    "Moonfly (Gogh)",
    "Night Owl (Gogh)",
    "Nightfly (Gogh)",
    "Nord (Gogh)",
    "Oxocarbon Dark (Gogh)",
    "Rosé Pine (Gogh)",
    "Rosé Pine Moon (Gogh)",
    "Solarized Dark (Gogh)",
    "Sonokai (Gogh)",
    "Synthwave (Gogh)",
    "Tokyo Night (Gogh)",
    "Tokyo Night Storm (Gogh)",
    "Zenburn (Gogh)",
  }
  if false { -- if you want to keep on the hardcoded list, change to true
    return color_schemes
  }

  -- otherwise make sure the `colors` dir next to wezterm.lua has color scheme filename to be the same as the name, ignoring extension
  local colors_dir = wezterm.config_dir:gsub("\\", "/") .. "/" .. "colors"
  color_schemes = {}
  for _, v in ipairs(wezterm.glob(colors_dir .. "/" .. "*", colors_dir)) do
    local name = v:gsub("^" .. colors_dir .. "/", ""):gsub(".yaml$", ""):gsub(".yml$", ""):gsub(".toml$", ""):gsub(".el$", "")
    table.insert(color_schemes, name)
  end
  table.sort(color_schemes)
  return color_schemes
end

local set_color_scheme = function(window, color_scheme_index)
  local color_schemes = get_color_schemes()
  color_scheme_index = color_scheme_index or wezterm.GLOBAL.color_scheme_index or math.random(#color_schemes)
  wezterm.GLOBAL.color_scheme_index = color_scheme_index

  local overrides = window:get_config_overrides() or {}
  overrides.color_scheme = color_schemes[color_scheme_index]
  window:set_config_overrides(overrides)
end

wezterm.on("window-config-reloaded", function(window)
  if not window:get_config_overrides() then
    set_color_scheme(window)
  end
end)

local M = {}

function M.apply_to_config(config)
  common.list_extend(config.keys, {
    {
      key = "LeftArrow",
      mods = "SHIFT|ALT",
      action = wezterm.action_callback(function(window)
        local color_schemes = get_color_schemes()
        local color_scheme_index = wezterm.GLOBAL.color_scheme_index
        set_color_scheme(
          window,
          color_scheme_index == 1 and #color_schemes or color_scheme_index - 1
        )
      end),
    },
    {
      key = "RightArrow",
      mods = "SHIFT|ALT",
      action = wezterm.action_callback(function(window)
        local color_schemes = get_color_schemes()
        local color_scheme_index = wezterm.GLOBAL.color_scheme_index
        set_color_scheme(
          window,
          color_scheme_index == #color_schemes and 1 or color_scheme_index + 1
        )
      end),
    },
  })
end

return M
