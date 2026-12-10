local wezterm = require("wezterm")

local is_windows = wezterm.target_triple:find("windows") ~= nil
local shells = {}

local function file_exists(path)
  if not path then
    return false
  end

  local file = io.open(path, "rb")
  if file then
    file:close()
    return true
  end

  return false
end

local function find_in_path(command)
  local path_separator = is_windows and ";" or ":"
  local directory_separator = is_windows and "\\" or "/"

  for directory in (os.getenv("PATH") or ""):gmatch("[^" .. path_separator .. "]+") do
    directory = directory:gsub('^"(.*)"$', "%1")
    local path = directory .. directory_separator .. command
    if file_exists(path) then
      return path
    end
  end

  return nil
end

if is_windows then
  local git_bash
  for _, path in ipairs({
    "C:/Program Files/Git/bin/bash.exe",
    wezterm.home_dir .. "/scoop/apps/git/current/bin/bash.exe",
    wezterm.home_dir .. "/AppData/Local/Programs/Git/bin/bash.exe",
  }) do
    if file_exists(path) then
      git_bash = path
      break
    end
  end

  local pwsh = find_in_path("pwsh.exe")
  local powershell = find_in_path("powershell.exe")
  local cmd = find_in_path("cmd.exe")

  shells = {
    { available = pwsh ~= nil, args = { pwsh, "-NoLogo" } },
    { available = powershell ~= nil, args = { powershell, "-NoLogo" } },
    { available = cmd ~= nil, args = { cmd } },
    { available = git_bash ~= nil, args = { git_bash, "--login", "-i" } },
  }
else
  for _, command in ipairs({ "fish", "zsh", "bash", "sh" }) do
    local path = find_in_path(command)
    table.insert(shells, {
      available = path ~= nil and path ~= "",
      args = { path, "-l" },
    })
  end
end

local default_prog
for _, shell in ipairs(shells) do
  if shell.available then
    default_prog = shell.args
    break
  end
end

return {
  default_prog = default_prog,
  default_cwd = wezterm.home_dir,
}
