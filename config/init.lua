local wezterm = require("wezterm")

local Config = {}
Config.__index = Config

function Config:init()
  return setmetatable({ options = {} }, self)
end

function Config:append(new_options)
  for key, value in pairs(new_options) do
    if self.options[key] ~= nil then
      wezterm.log_warn("Duplicate config option detected: ", {
        old = self.options[key],
        new = value,
      })
    else
      self.options[key] = value
    end
  end

  return self
end

return Config
