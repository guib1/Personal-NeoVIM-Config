-- Guib Setup for NeoVIM
-- Leader precisa ser definido antes do lazy.nvim carregar os plugins
vim.g.mapleader = "\\"
vim.g.maplocalleader = "\\"

require("core.options")
require("core.keymaps")
require("core.autocmds")
require("config.lazy")
