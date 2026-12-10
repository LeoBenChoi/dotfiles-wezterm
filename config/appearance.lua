local wezterm = require("wezterm")

local wallpaper_change_interval = 30 * 60

local function schedule_wallpaper_change()
  if wezterm.GLOBAL.wallpaper_change_scheduled then
    return
  end

  wezterm.GLOBAL.wallpaper_change_scheduled = true
  wezterm.time.call_after(wallpaper_change_interval, function()
    wezterm.GLOBAL.wallpaper_change_scheduled = false
    wezterm.reload_configuration()
  end)
end

return function()
  schedule_wallpaper_change()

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
    window_decorations = "INTEGRATED_BUTTONS|RESIZE",
    -- initial_cols = 120,
  }

  if #wallpapers > 0 then
    options.window_background_image = wallpapers[math.random(#wallpapers)]
    options.window_background_image_hsb = {
      brightness = 0.05,
      saturation = 0.55,
    }
  end

  return options
end
