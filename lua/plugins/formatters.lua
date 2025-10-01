return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      setup = {
        ruff = function(_, opts)
          require("lspconfig").ruff.setup(opts)
          return true
        end,
        pyright = function(_, opts)
          local util = require("lspconfig.util")
          opts.on_attach = opts.on_attach
          opts.capabilities = opts.capabilities
          opts.flags = opts.flags
          opts.settings = {
            python = {
              analysis = {
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
                diagnosticMode = "openFilesOnly",
              },
            },
          }
          opts.root_dir = function(fname)
            return util.root_pattern(".git", "setup.py", "setup.cfg", "pyproject.toml", "requirements.txt")(fname)
              or vim.fs.dirname(fname)
          end
          require("lspconfig").pyright.setup(opts)
          return true
        end,
      },
      ruff = {
        init_options = {
          settings = {
            -- e.g. configuration path or logging
            -- configuration = "~/.config/ruff.toml"
          },
        },
      },
      pyright = {},
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        python = { "ruff_fix", "ruff_format", "ruff_organize_imports" },
      },
      format_on_save = {
        lsp_fallback = true,
        timeout_ms = 2000,
      },
    },
  },
}
