local wezterm = require("wezterm")

local function local_plugin_url(name)
  local path = (wezterm.config_dir .. "/plugins/" .. name):gsub("\\", "/")
  if wezterm.target_triple:find("windows") then
    return "file:///" .. path
  end

  return "file://" .. path
end

local function load_plugin(name, remote_url)
  local local_url = local_plugin_url(name)
  local ok, plugin = pcall(wezterm.plugin.require, local_url)

  if not ok then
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
  package.path = table.concat({
    wezterm.config_dir .. "/plugins/resurrect.wezterm/plugin/?.lua",
    package.path,
  }, ";")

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

  local tabline = load_plugin(
    "tabline.wez",
    "https://github.com/michaelbrusegard/tabline.wez"
  )

  if not tabline then
    return
  end

  tabline.setup({
    options = {
      icons_enabled = true,
      theme = "Tokyo Night",
      tabs_enabled = true,
      section_separators = {
        left = wezterm.nerdfonts.pl_left_hard_divider,
        right = wezterm.nerdfonts.pl_right_hard_divider,
      },
      component_separators = {
        left = wezterm.nerdfonts.pl_left_soft_divider,
        right = wezterm.nerdfonts.pl_right_soft_divider,
      },
      tab_separators = {
        left = wezterm.nerdfonts.pl_left_hard_divider,
        right = wezterm.nerdfonts.pl_right_hard_divider,
      },
    },
    sections = {
      tabline_a = { "mode" },
      tabline_b = { "workspace" },
      tabline_c = { " " },
      tab_active = {
        "index",
        { "parent", padding = 0 },
        "/",
        { "cwd", padding = { left = 0, right = 1 } },
        { "zoomed", padding = 0 },
      },
      tab_inactive = {
        "index",
        { "process", padding = { left = 0, right = 1 } },
      },
      tabline_x = {},
      tabline_y = {
        { "datetime", style = "%Y-%m-%d %H:%M" },
      },
      tabline_z = { "domain" },
    },
    extensions = {},
  })

  tabline.apply_to_config(config)
end
