return {
  -- ==================================
  -- better around motions
  -- ==================================
  {
    "nvim-mini/mini.ai",
    version = "*",
    event = { "BufReadPost", "BufNewFile" },
    opts = {},
  },
  -- ==================================
  -- better surround motion
  -- ==================================
  {
    "nvim-mini/mini.surround",
    version = "*",
    event = { "BufReadPost", "BufNewFile" },
    opts = {
      n_lines = 500,
    },
  },
}

