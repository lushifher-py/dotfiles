return {
  "folke/flash.nvim",
  event = "VeryLazy",
  opts = {
    -- Keep labels easy to reach on home row
    labels = "asdfghjklqwertyuiopzxcvbnm",
    search = {
      multi_window = true,
    },
    label = {
      uppercase = false,
      rainbow = {
        enabled = false, 
      },
    },
    prompt = {
      enabled = true,
      prefix = { { "  " , "FlashPromptIcon" } },
    },
    modes = {
      search = {
        enabled = true,
      },
      char = {
        enabled = true,
      },
    },
  },
  keys = {
    { "<leader>s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
    { "<leader>S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
    { "r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
    { "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
  },
}
