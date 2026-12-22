return {
    --===========================================
    -- autopair support
    -- ==========================================
  {
    "echasnovski/mini.pairs",
    version = "*",
    event = "InsertEnter",
    opts = {
      modes = { insert = true, command = false, terminal = false },
    },
  },

  --==================================================
  -- indentation
  -- =================================================
  {
    "echasnovski/mini.indentscope",
    version = "*",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      draw = {
        delay = 50,
      },
      options = {
        try_as_border = true,
      },
      symbol = "│",
    },
    init = function()
      vim.api.nvim_create_autocmd("FileType", {
        pattern = {
          "help",
          "checkhealth",
          "lazy",
          "mason",
          "oil",
          "TelescopePrompt",
          "TelescopeResults",
        },
        callback = function()
          vim.b.miniindentscope_disable = true
        end,
      })
    end,
  },
}
