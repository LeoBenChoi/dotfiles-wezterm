local Config = require("config")

return Config:init()
  :append(require("config.launch"))
  :append(require("config.fonts"))
  :append(require("config.appearance")()).options
