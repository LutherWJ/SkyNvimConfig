-- Indentation
vim.opt.expandtab = true   -- Use spaces instead of tabs
vim.opt.shiftwidth = 4     -- Size of an indent
vim.opt.tabstop = 4        -- Number of spaces tabs count for
vim.opt.softtabstop = 4    -- Number of spaces a tab counts for while editing

-- UI
vim.opt.number = true         -- Show line numbers
vim.opt.relativenumber = true -- Show relative line numbers
vim.opt.signcolumn = "yes"    -- Always show sign column (prevents text shift)
vim.opt.cursorline = true     -- Highlight the current line
vim.opt.termguicolors = true  -- True color support

-- Search
vim.opt.ignorecase = true  -- Ignore case when searching
vim.opt.smartcase = true   -- ...unless capital letters are used

-- Behavior
vim.opt.updatetime = 250   -- Faster completion (4000ms default)
vim.opt.timeoutlen = 300   -- Faster key sequence completion
vim.opt.scrolloff = 8      -- Lines of context
vim.opt.sidescrolloff = 8  -- Columns of context
vim.opt.clipboard = "unnamedplus" -- Sync with system clipboard
