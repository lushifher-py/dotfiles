return{
  'stevearc/oil.nvim',
  ---@module 'oil'
  ---@type oil.SetupOpts
  dependencies = { { "nvim-mini/mini.icons", opts = {} } },
  --loading
  cmd = "Oil",
  keys = {
    { "-", function() 
      require("oil").open_float()
    end, desc = "open oil in float mode"},
  },
  opts = {
    default_file_explorer = false,
    --float custom
    float = {
      padding = 10,
      max_width = 0.5,
      max_height = 0.3,
      border = "rounded",
    },

    --keys
    keymaps = {
      ["e"] = { "actions.select" },
      ["q"] = { "actions.close" },
      ["gd"]= { 
        desc = "toggle detailed file view",
        callback = function()
          detail = not detail
          if detail then
            require("oil").set_columns({ "icon", "permissions", "size", "mtime" })
          else
            require("oil").set_columns({ "icon" })
          end
        end,
        },
    },
    
    --show
    view_options = {
      show_hidden = true,
      is_always_hidden = function(name, bufnr)
        return name == ".."
      end
    },
  },
}
