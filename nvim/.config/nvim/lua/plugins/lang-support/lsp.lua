return {
  {
    "mason-org/mason-lspconfig.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason-org/mason.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = function()
      return {
        ensure_installed = require("config.langdb").get_lsp(),
        automatic_enable = true,
      }
    end,
    config = function(_, opts)
      --keybinds
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("UserLspAttach", { clear = true }),
        callback = function(args)
          local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = args.buf, desc = "LSP: " .. desc })
          end

          map("n", "gd", vim.lsp.buf.definition, "Go to definition")
          map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
          map("n", "gr", vim.lsp.buf.references, "Go to references")
          map("n", "gI", vim.lsp.buf.implementation, "Go to implementation")
          map("n", "K", function()
            vim.lsp.buf.hover({ border = "rounded" })
          end, "Hover documentation")
          map("n", "<leader>lca", vim.lsp.buf.code_action, "Code action")
          map("n", "<leader>lrn", vim.lsp.buf.rename, "Rename symbol")
          map("n", "<leader>lcd", vim.diagnostic.open_float, "Line diagnostics")
        end,
      })

      require("mason-lspconfig").setup(opts)
    end,
  },
}
