local wezterm = require("wezterm")

local function load_plugin(name, remote_url)
  local plugin_dir = wezterm.config_dir .. "/plugins/" .. name .. "/plugin"
  local init_path = plugin_dir .. "/init.lua"
  local file = io.open(init_path, "rb")
  local ok
  local plugin

  if file then
    file:close()
    package.path = plugin_dir .. "/?.lua;" .. package.path
    ok, plugin = pcall(dofile, init_path)
  else
    ok, plugin = pcall(wezterm.plugin.require, remote_url)
  end

  if not ok then
    wezterm.log_warn(
      "Unable to load WezTerm plugin: " .. name .. ": " .. tostring(plugin)
    )
    return nil
  end

  return plugin
end

return function(config)
  local resurrect = load_plugin(
    "resurrect.wezterm",
    "https://github.com/StephenGemin/resurrect.wezterm"
  )

  if resurrect then
    resurrect.setup(config, {
      periodic_interval = 300,
      restore_delay = 0,
      save_workspaces = true,
      save_windows = true,
      save_tabs = true,
      save_on_focus_loss = true,
      keybindings = true,
      status_bar = false,
    })
  end

  local tabs = load_plugin(
    "wezterm-tabs",
    "https://github.com/yriveiro/wezterm-tabs"
  )

  if not tabs then
    return
  end

  local color_scheme = config.color_scheme or "Tokyo Night"
  local scheme = wezterm.get_builtin_color_schemes()[color_scheme]

  if scheme then
    scheme.tab_bar = {
      background = "#16161e",
      active_tab = {
        bg_color = "#7aa2f7",
        fg_color = "#16161e",
        intensity = "Bold",
      },
      inactive_tab = {
        bg_color = "#1a1b26",
        fg_color = "#787c99",
      },
      inactive_tab_hover = {
        bg_color = "#292e42",
        fg_color = "#c0caf5",
      },
      new_tab = {
        bg_color = "#16161e",
        fg_color = "#7aa2f7",
      },
      new_tab_hover = {
        bg_color = "#292e42",
        fg_color = "#c0caf5",
      },
    }

    config.color_schemes = config.color_schemes or {}
    config.color_schemes[color_scheme] = scheme
  end

  tabs.apply_to_config(config, {
    tabs = {
      tab_bar_at_bottom = false,
    },
  })
end
