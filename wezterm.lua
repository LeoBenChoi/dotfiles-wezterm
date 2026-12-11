local Config = require("config")

local config = Config:init()
  :append(require("config.launch"))
  :append(require("config.fonts"))
  :append(require("config.appearance")()).options

require("config.plugins")(config)

return config
