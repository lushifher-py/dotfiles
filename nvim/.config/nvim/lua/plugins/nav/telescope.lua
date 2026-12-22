return {
  "nvim-telescope/telescope.nvim",
  version = "*",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
  },
  keys = {
    { "<leader>ff", function() require("telescope.builtin").find_files() end, desc = "Find files" },
    { "<leader>fg", function() require("telescope.builtin").live_grep() end, desc = "Grep for words in cwd" },
    { "<leader>fb", function() require("telescope.builtin").buffers() end, desc = "Look into current active buffers" },
    { "<leader>fh", function() require("telescope.builtin").help_tags() end, desc = "Search in help files" },
    { "<leader>fr", function() require("telescope.builtin").oldfiles() end, desc = "Open recent files" },
    { "<leader>fk", function() require("telescope.builtin").keymaps() end, desc = "Show keymaps" },
    { "<leader>fs", function() require("telescope.builtin").current_buffer_fuzzy_find() end, desc = "String search" },
    { "<leader>fa", function() require("telescope.builtin").builtin() end, desc = "Open telescope" },
  },
  opts = function()
    local actions = require("telescope.actions")

    return {
      defaults = {
        prompt_prefix = "   ",
        selection_caret = "❯ ",
        entry_prefix = "   ",
        sorting_strategy = "ascending",
        layout_strategy = "horizontal",
        layout_config = {
          horizontal = {
            prompt_position = "top",
            preview_width = 0.55,
          },
          width = 0.87,
          height = 0.80,
        },
        file_ignore_patterns = { "%.git/" },
        -- borderchars = { "─", "│", "─", "│", "╭", "╮", "╯", "╰" },
        mappings = {
          i = {
            ["<Esc>"] = actions.close,
          },
        },
      },
      pickers = {
        find_files = {
          theme = "dropdown",
          previewer = false,
          layout_config = { width = 0.5, height = 0.5 },
        },
        oldfiles = {
          theme = "dropdown",
          previewer = false,
          layout_config = { width = 0.55, height = 0.5 },
        },
        buffers = {
          theme = "dropdown",
          previewer = false,
          initial_mode = "normal",
          layout_config = { width = 0.5, height = 0.4 },
          mappings = {
            n = {
              ["dd"] = actions.delete_buffer,
            },
          },
        },
        current_buffer_fuzzy_find = {
          theme = "ivy",
          previewer = false,
          layout_config = { height = 0.35 },
        },
        help_tags = {
          theme = "ivy",
          layout_config = { height = 0.45 },
        },
        keymaps = {
          theme = "dropdown",
          layout_config = { width = 0.6, height = 0.5 },
        },
        builtin = {
          theme = "dropdown",
          previewer = false,
          layout_config = { width = 0.4, height = 0.45 },
        },
      },
    }
  end,
  config = function(_, opts)
    local telescope = require("telescope")
    telescope.setup(opts)
    pcall(telescope.load_extension, "fzf")
  end,
}

