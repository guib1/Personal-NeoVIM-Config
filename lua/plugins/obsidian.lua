-- Fork mantido pela comunidade (o epwalsh/obsidian.nvim foi arquivado)
return {
  "obsidian-nvim/obsidian.nvim",
  version = "*",
  ft = "markdown",
  cmd = "Obsidian",
  dependencies = { "nvim-lua/plenary.nvim" },
  opts = {
    legacy_commands = false,
    workspaces = {
      {
        name = "notes",
        path = "~/Documents/obsidian-vault",
      },
    },
    completion = { nvim_cmp = true, blink = false },
    ui = { enable = true },
  },
  init = function()
    -- obsidian.nvim usa conceal para os checkboxes/links em markdown
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "markdown",
      callback = function() vim.opt_local.conceallevel = 2 end,
    })
  end,
}
