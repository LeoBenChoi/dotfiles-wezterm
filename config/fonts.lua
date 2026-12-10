local wezterm = require("wezterm")

return {
  -- 字体按顺序回退；未安装的字体会被自动跳过。
  font = wezterm.font_with_fallback({
    "Maple Mono NL NFMono CN",
    "JetBrains Mono",
    "Cascadia Code",
    "Microsoft YaHei UI",
  }),
}
