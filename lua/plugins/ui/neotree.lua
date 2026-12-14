return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons",
    "MunifTanjim/nui.nvim",
  },
  lazy = false, -- neo-tree will lazily load itself
  ---@module "neo-tree"
  ---@type neotree.Config?
  opts = {
    close_if_last_window = true,
    filesystem = {
      follow_current_file = { enabled = true }, -- destaca o arquivo aberto
      use_libuv_file_watcher = true, -- atualiza sozinho quando arquivos mudam
      hijack_netrw_behavior = "open_current",
      filtered_items = { hide_dotfiles = false, hide_gitignored = false },
    },
    window = { width = 32 },
  },
}
