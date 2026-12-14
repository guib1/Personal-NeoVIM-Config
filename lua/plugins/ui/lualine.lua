return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    options = {
      theme = "dracula",
      globalstatus = true,
      disabled_filetypes = { statusline = { "snacks_dashboard" } },
    },
    sections = {
      lualine_c = { { "filename", path = 1 } },
      lualine_x = {
        {
          function()
            local names = vim.tbl_map(function(c) return c.name end, vim.lsp.get_clients({ bufnr = 0 }))
            return #names > 0 and (" " .. table.concat(names, ",")) or ""
          end,
        },
        "encoding",
        "filetype",
      },
    },
    extensions = { "neo-tree", "lazy", "toggleterm", "mason" },
  },
}
