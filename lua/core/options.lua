vim.opt.number = true
vim.opt.relativenumber = false
vim.opt.numberwidth = 2 -- set width of line number column
vim.opt.signcolumn = "yes" -- always show sign column
vim.opt.wrap = false -- display lines as single line
vim.opt.scrolloff = 10 -- number of lines to keep above/below cursor
vim.opt.sidescrolloff = 8 -- number of columns to keep to the left/right of cursor

-- Tab spacing/behavior
vim.opt.expandtab = true -- convert tabs to spaces
vim.opt.shiftwidth = 4 -- number of spaces inserted for each indentation level
vim.opt.tabstop = 4 -- number of spaces inserted for tab character
vim.opt.softtabstop = 4 -- number of spaces inserted for <Tab> key
vim.opt.smartindent = true -- enable smart indentation
vim.opt.breakindent = true -- enable line breaking indentation

vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.opt.backup = false -- disable backup file creation
vim.opt.writebackup = false -- prevent editing of files being edited elsewhere
vim.opt.swapfile = false -- undofile já cobre a recuperação
vim.opt.undofile = true -- enable persistent undo
vim.opt.clipboard = "unnamedplus" -- enable system clipboard access (wl-clipboard)
vim.opt.conceallevel = 0 -- so that `` is visible in markdown files
vim.opt.fileencoding = "utf-8" -- set file encoding to UTF-8
vim.opt.mouse = "a" -- enable mouse support
vim.opt.showmode = false -- hide mode display (lualine mostra)
vim.opt.splitbelow = true -- force horizontal splits below current window
vim.opt.splitright = true -- force vertical splits right of current window
vim.opt.termguicolors = true -- enable term GUI colors
vim.opt.timeoutlen = 400 -- tempo para sequências de teclas (which-key mostra o resto)
vim.opt.updatetime = 100 -- set faster completion
vim.opt.cursorline = true -- highlight current line
vim.opt.hlsearch = true -- highlight all matches in search
vim.opt.ignorecase = true -- ignore case in search
vim.opt.smartcase = true -- match case if explicitly stated
vim.opt.inccommand = "split" -- preview ao vivo de :s/x/y
vim.opt.confirm = true -- pergunta em vez de falhar ao sair com buffer modificado
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
vim.opt.winborder = "rounded" -- bordas em hover/diagnósticos (nvim 0.11+)

-- Diagnósticos (desde o 0.11 o virtual_text vem desligado por padrão)
vim.diagnostic.config({
  virtual_text = { spacing = 2, prefix = "●" },
  severity_sort = true,
  float = { source = true },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = " ",
      [vim.diagnostic.severity.WARN] = " ",
      [vim.diagnostic.severity.INFO] = " ",
      [vim.diagnostic.severity.HINT] = "󰌵 ",
    },
  },
})

-- Obs: o hack "\027[>1u" para o Kitty foi removido: o Neovim >= 0.10 já
-- negocia o kitty keyboard protocol sozinho (e o backspace funciona).
