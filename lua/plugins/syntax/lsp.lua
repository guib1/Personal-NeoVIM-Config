-- LSP usando a API nativa do Neovim 0.11+ (vim.lsp.config / vim.lsp.enable).
-- O `require("lspconfig").x.setup()` antigo está deprecado.
return {
  {
    "mason-org/mason.nvim",
    cmd = "Mason",
    build = ":MasonUpdate",
    opts = { ui = { border = "rounded" } },
  },
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason-org/mason.nvim",
      "mason-org/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      -- Capabilities do nvim-cmp para todos os servidores
      vim.lsp.config("*", {
        capabilities = require("cmp_nvim_lsp").default_capabilities(),
      })

      -- Python
      vim.lsp.config("pyright", {
        settings = {
          python = {
            analysis = {
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
              diagnosticMode = "workspace",
            },
            venvPath = ".",
            venv = ".venv",
          },
        },
      })

      -- Lua (para editar esta própria config sem avisos de `vim` indefinido)
      vim.lsp.config("lua_ls", {
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
            diagnostics = { globals = { "vim", "Snacks" } },
          },
        },
      })

      require("mason").setup()
      require("mason-lspconfig").setup({
        -- pyright vem do pacman (o npm do mise não tem versão global de node)
        -- jdtls fica em ~/.local/share/jdtls (o pacote do Mason aponta para um snapshot removido)
        ensure_installed = { "lua_ls" },
        -- jdtls é iniciado pelo nvim-jdtls (languages/java.lua); habilitar aqui duplicaria o cliente
        automatic_enable = { exclude = { "jdtls" } },
      })

      -- Servidores instalados fora do Mason (pacman)
      if vim.fn.executable("pyright-langserver") == 1 then
        vim.lsp.enable("pyright")
      end

      -- Keymaps quando um LSP se conecta ao buffer (IntelliSense features)
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspConfig", {}),
        callback = function(ev)
          local function map(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, silent = true, desc = desc })
          end
          map("n", "<leader>d", vim.diagnostic.open_float, "Show line diagnostics")
          map("n", "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, "Prev diagnostic")
          map("n", "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, "Next diagnostic")
          map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
          map("n", "gd", function() Snacks.picker.lsp_definitions() end, "Go to definition")
          map("n", "gi", function() Snacks.picker.lsp_implementations() end, "Go to implementation")
          map("n", "gr", function() Snacks.picker.lsp_references() end, "Show references")
          map("n", "gy", function() Snacks.picker.lsp_type_definitions() end, "Go to type definition")
          map("n", "K", vim.lsp.buf.hover, "Hover documentation")
          map("i", "<C-k>", vim.lsp.buf.signature_help, "Signature help")
          map("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")
          map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code actions")
          map("n", "<leader>cf", function() vim.lsp.buf.format({ async = true }) end, "Format code")
          map("n", "<leader>ch", function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf }), { bufnr = ev.buf })
          end, "Toggle inlay hints")
        end,
      })
    end,
  },
}
