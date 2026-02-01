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

local cycle_color_scheme = function(window, delta)
  local color_scheme_index = wezterm.GLOBAL.color_scheme_index
  local color_schemes = get_color_schemes()

  local next_index = (color_scheme_index - 1 + delta) % #color_schemes + 1
  set_color_scheme(window, next_index)
end
local next_color_scheme_action = wezterm.action_callback(function(window)
  cycle_color_scheme(window, 1)
end)
local prev_color_scheme_action = wezterm.action_callback(function(window)
  cycle_color_scheme(window, -1)
end)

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
      action = next_color_scheme_action,
    },
    {
      key = "RightArrow",
      mods = "SHIFT|ALT",
      action = prev_color_scheme_action,
    },
  })

  wezterm.on("augment-command-palette", function(window, pane)
    return {
      {
        brief = "Window: Next Colour scheme",
        icon = "md_palette",
        action = next_color_scheme_action,
      },
      {
        brief = "Window: Previous Colour scheme",
        icon = "md_palette",
        action = prev_color_scheme_action,
      },
      {
        brief = "Window: Choose Colour scheme",
        icon = "md_palette",
        action = wezterm.action_callback(function(window)
          local color_schemes = get_color_schemes()
          local choices = {}
          for i, v in ipairs(color_schemes) do
            table.insert(choices, { id = tostring(i), label = v })
          end

          window:perform_action(
            wezterm.action.InputSelector({
              action = wezterm.action_callback(function(window, pane, id, label)
                if not id and not label then
                  return
                end

                local selection = tonumber(id) or label
                set_color_scheme(window, selection)
              end),
              title = "Choose Colour scheme",
              choices = choices,
              description = "Select the number of the colour scheme or press / to search.",
            }),
            window:active_pane()
         )
        end)
      },
    }
  end)
end

return M
