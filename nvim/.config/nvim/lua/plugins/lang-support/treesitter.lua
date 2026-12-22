return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  build = ":TSUpdate",
  keys = {
    { "<leader>gt", "<cmd>InspectTree<cr>", desc = "Open Treesitter view" },
  },
  config = function()
    local ts = require("nvim-treesitter")
    local langs = require("config.langdb").get_languages()

    -- Install any missing parsers as mentioned in langdb
    local installed = ts.get_installed()
    local missing = vim.tbl_filter(function(lang)
      return not vim.tbl_contains(installed, lang)
    end, langs)

    if #missing > 0 then
      ts.install(missing)
    end

    -- safe call toy treesitter
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("UserTreesitter", { clear = true }),
      callback = function(args)
        local ft = args.match
        local lang = vim.treesitter.language.get_lang(ft) or ft

        --highlights and indentation
        if pcall(vim.treesitter.start, args.buf, lang) then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
