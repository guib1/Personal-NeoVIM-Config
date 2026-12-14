-- Java via nvim-jdtls. O servidor fica em ~/.local/share/jdtls (link em ~/.local/bin/jdtls),
-- com fallback para o jdtls do Mason. Precisa de Java 21+ (jdk-openjdk).
return {
  {
    "mfussenegger/nvim-jdtls",
    ft = "java",
    dependencies = { "hrsh7th/cmp-nvim-lsp" },
    config = function()
      local function start_jdtls()
        local root_dir = vim.fs.root(0, { "gradlew", "mvnw", "pom.xml", "build.gradle", "build.gradle.kts", "settings.gradle", ".git" })
        if not root_dir then
          root_dir = vim.fn.getcwd()
        end
        -- Um workspace por projeto (evita que projetos diferentes se misturem)
        local workspace = vim.fn.stdpath("cache") .. "/jdtls/" .. vim.fn.fnamemodify(root_dir, ":p:h:t")

        require("jdtls").start_or_attach({
          cmd = {
            "jdtls",
            "-data", workspace,
            "--jvm-arg=-javaagent:" .. vim.fn.expand("~/.local/share/jdtls/lombok.jar"), -- suporte a Lombok
          },
          root_dir = root_dir,
          capabilities = require("cmp_nvim_lsp").default_capabilities(),
          settings = {
            java = {
              signatureHelp = { enabled = true },
              inlayHints = { parameterNames = { enabled = "all" } },
              completion = {
                favoriteStaticMembers = {
                  "org.junit.Assert.*",
                  "org.junit.jupiter.api.Assertions.*",
                  "org.mockito.Mockito.*",
                },
              },
              sources = { organizeImports = { starThreshold = 9999, staticStarThreshold = 9999 } },
            },
          },
        })
      end

      local function on_java(buf)
        start_jdtls()
        local jdtls = require("jdtls")
        local function map(lhs, rhs, desc, mode)
          vim.keymap.set(mode or "n", lhs, rhs, { buffer = buf, desc = desc })
        end
        map("<leader>co", jdtls.organize_imports, "Java: Organize imports")
        map("<leader>cv", jdtls.extract_variable, "Java: Extract variable")
        map("<leader>cm", function() jdtls.extract_method(true) end, "Java: Extract method", "x")
      end

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("GuibJdtls", { clear = true }),
        pattern = "java",
        callback = function(ev) on_java(ev.buf) end,
      })
      -- O FileType do primeiro buffer já disparou antes do plugin carregar
      if vim.bo.filetype == "java" then
        on_java(vim.api.nvim_get_current_buf())
      end
    end,
  },
}
