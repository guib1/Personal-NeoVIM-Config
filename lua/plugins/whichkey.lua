-- Mostra os atalhos disponíveis depois de apertar o leader (\)
return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    preset = "modern",
    spec = {
      { "<leader>b", group = "buffer" },
      { "<leader>c", group = "code" },
      { "<leader>f", group = "find (telescope)" },
      { "<leader>g", group = "git / gradle" },
      { "<leader>gh", group = "hunks" },
      { "<leader>s", group = "search (snacks)" },
      { "<leader>w", group = "window" },
    },
  },
  keys = {
    { "<leader>?", function() require("which-key").show({ global = false }) end, desc = "Buffer keymaps" },
  },
}
