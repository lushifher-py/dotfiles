vim.g.mapleader = " " 
vim.g.maplocalleader = " " 

--important binds
vim.keymap.set ("i", "jk", "<Esc>", {desc = "quick escape"})
vim.keymap.set ("n", "<leader>w", "<cmd>w<cr>", {desc = "quick escape"})
vim.keymap.set ("n", "<leader>e", "<cmd>Ex<cr>", {desc = "quick escape"})
vim.keymap.set ("n", "<leader>q", "<cmd>q<cr>", {desc = "quick escape"})

-- normal wrap navigation
vim.keymap.set("n", "j", function()
	return vim.v.count == 0 and "gj" or "j"
end, { expr = true, silent = true, desc = "Down (wrap-aware)" })
vim.keymap.set("n", "k", function()
	return vim.v.count == 0 and "gk" or "k"
end, { expr = true, silent = true, desc = "Up (wrap-aware)" })

vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR><Esc>", { desc = "Clear search highlights" })

--search motion
vim.keymap.set("n", "n", "nzzzv", { desc = "Next search result (centered)" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Previous search result (centered)" })

--page motion
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Half page down (centered)" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Half page up (centered)" })

--buffer motion
vim.keymap.set("n", "<leader>bn", ":bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<leader>bp", ":bprevious<CR>", { desc = "Previous buffer" })

--pane motions
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window/pane" })
vim.keymap.set("n", "<C-j>", "<C-W>j", { desc = "Move to bottom window/pane" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to top window/pane" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window/pane" })

--pane split
vim.keymap.set("n", "<leader>pv", ":vsplit<CR>", { desc = "Split window vertically" })
vim.keymap.set("n", "<leader>ph", ":split<CR>", { desc = "Split window horizontally" })

--visual selections
vim.keymap.set("v", "<", "<gv", { desc = "Indent left and reselect" })
vim.keymap.set("v", ">", ">gv", { desc = "Indent right and reselect" })

