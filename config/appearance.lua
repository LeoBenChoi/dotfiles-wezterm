local wezterm = require("wezterm")

return function()
  local wallpapers = {}
  for _, extension in ipairs({ "jpg", "jpeg", "png" }) do
    for _, path in ipairs(wezterm.glob(wezterm.config_dir .. "/backdrops/*." .. extension)) do
      table.insert(wallpapers, path)
      wezterm.add_to_config_reload_watch_list(path)
    end
  end

  local options = {
    -- 窗口与配色。
    -- color_scheme = "Builtin Solarized Dark",
    -- color_scheme = "Catppuccin Mocha",
    color_scheme = 'Tokyo Night',
    -- window_background_opacity = 0.96,
    -- 隐藏window title bar，保留集成按钮和调整大小功能。
    window_decorations = "RESIZE",
    window_frame = {
      active_titlebar_bg = "rgba(0, 0, 0, 0.45)",
      inactive_titlebar_bg = "rgba(0, 0, 0, 0.30)",
    },
    -- initial_cols = 120,
  }
  
  if #wallpapers > 0 then
    options.background = {
      {
        source = { File = wallpapers[math.random(#wallpapers)] },
        width = "Cover",
        height = "Cover",
        horizontal_align = "Center",
        vertical_align = "Middle",
        repeat_x = "NoRepeat",
        repeat_y = "NoRepeat",
        hsb = {
          brightness = 0.05,
          saturation = 0.55,
        },
      },
    }
  end

  return options
end
