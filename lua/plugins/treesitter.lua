-- nvim-treesitter (branch main): o branch master está congelado e
-- não suporta o Neovim 0.12. Requer o CLI `tree-sitter` (já instalado).
local parsers = {
  "c", "cpp", "lua", "vim", "vimdoc", "query", "elixir", "heex", "javascript",
  "typescript", "tsx", "html", "css", "java", "python", "bash", "json", "yaml",
  "toml", "markdown", "markdown_inline", "regex", "diff", "gitcommit",
}

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").install(parsers)

    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("GuibTreesitter", { clear = true }),
      callback = function(ev)
        if pcall(vim.treesitter.start, ev.buf) then
          vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
