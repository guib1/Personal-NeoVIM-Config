-- Leader é definido em init.lua (\)
local map = vim.keymap.set

-- Open Neotree bind
map("n", "'", function()
  require("neo-tree.command").execute({ toggle = true })
end, { desc = "Toggle Neo-tree" })

-- Open bottom terminal (VS Code style)
-- Em modo terminal use <C-\> (o \ sozinho causava atraso ao digitar \ no terminal)
map("n", "<leader>t", "<cmd>ToggleTerm<cr>", { desc = "Toggle Terminal" })

-- Gradle (no terminal 1 do toggleterm)
map("n", "<leader>gj", function() require("toggleterm").exec("gradle run", 1) end, { desc = "Gradle: Run Project" })
map("n", "<leader>gb", function() require("toggleterm").exec("gradle build", 1) end, { desc = "Gradle: Build" })
map("n", "<leader>gt", function() require("toggleterm").exec("gradle test", 1) end, { desc = "Gradle: Run Tests" })

-- General Commands

-- Disable arrow keys for navigation
map("n", "<left>", '<cmd>echo "Use h to move!!"<CR>')
map("n", "<right>", '<cmd>echo "Use l to move!!"<CR>')
map("n", "<up>", '<cmd>echo "Use k to move!!"<CR>')
map("n", "<down>", '<cmd>echo "Use j to move!!"<CR>')

-- Limpa o destaque da busca
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })

-- Salvar com Ctrl+S
map({ "n", "x" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save file" })

-- Easily split windows
map("n", "<leader>wv", "<cmd>vsplit<cr>", { desc = "[W]indow Split [V]ertical" })
map("n", "<leader>wh", "<cmd>split<cr>", { desc = "[W]indow Split [H]orizontal" })

-- Navegar entre splits com Ctrl+hjkl
map("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Go to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Go to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

-- Buffers
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Prev buffer" })
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })
map("n", "<leader>bd", function() Snacks.bufdelete() end, { desc = "Delete buffer" })

-- Mover linhas selecionadas
map("x", "J", ":m '>+1<cr>gv=gv", { desc = "Move selection down", silent = true })
map("x", "K", ":m '<-2<cr>gv=gv", { desc = "Move selection up", silent = true })

-- Stay in indent mode
map("v", "<", "<gv", { desc = "Indent left in visual mode" })
map("v", ">", ">gv", { desc = "Indent right in visual mode" })

-- Colar sobre seleção sem perder o registrador
map("x", "<leader>p", [["_dP]], { desc = "Paste without yanking" })

-- Exit Vim's terminal mode
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Close window
map("n", "<leader>cw", "<cmd>close<cr>", { desc = "Close window" })

-- Menu de contexto (nvzone/menu): botão direito ou Ctrl+T
map("n", "<C-t>", function() require("menu").open("default") end, { desc = "Context menu" })
map({ "n", "v" }, "<RightMouse>", function()
  require("menu.utils").delete_old_menus()
  vim.cmd.exec('"normal! \\<RightMouse>"')
  require("menu").open("default", { mouse = true })
end, { desc = "Context menu" })
