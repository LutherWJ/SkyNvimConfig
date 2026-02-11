-- Save all with Ctrl+S
-- In insert mode, <cmd>wa<cr> allows saving without leaving insert mode
vim.keymap.set({ "n", "i", "v" }, "<C-s>", "<cmd>wa<cr>", { desc = "Save all" })

-- Disable Ctrl+Z to prevent accidental suspension
-- Often users hit this accidentally and think Neovim crashed
vim.keymap.set({ "n", "i", "v" }, "<C-z>", "<nop>", { desc = "Disable suspension" })