return {
  {
    "mason-org/mason.nvim",
    cmd = { "Mason", "MasonInstall", "MasonUpdate", "MasonUninstall", "MasonLog" },
    build = ":MasonUpdate",
    keys = {
      { "<leader>gm", "<cmd>Mason<cr>", desc = "Open Mason" },
    },
    opts = {
      ui = {
        border = "rounded",
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    },
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = {
      "mason-org/mason.nvim",
    },
    lazy = false,
    opts = function()
      return {
        ensure_installed = require("config.langdb").get_tools(),
        auto_update = false,
        run_on_start = true,
      }
    end,
  },
}
