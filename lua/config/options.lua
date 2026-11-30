vim.opt.expandtab = false -- Keep tabs as tabs (not spaces)
vim.opt.shiftwidth = 4 -- Amount to indent with << and >>
vim.opt.tabstop = 4 -- How many spaces are shown per Tab
vim.opt.softtabstop = 4 -- How many spaces are applied when pressing Tab

vim.opt.smarttab = true
vim.opt.smartindent = true
vim.opt.autoindent = true -- Keep identation from previous line
-- Enable break indent
vim.opt.breakindent = true

-- Always show relative line numbers
vim.opt.number = true
vim.opt.relativenumber = true

-- Show line under cursor
vim.opt.cursorline = true

-- Store undos between sessions
vim.opt.undofile = true

-- Enable mouse mode, can be useful for resizing splits for example!
vim.opt.mouse = "a"

-- Don't show the mode, since it's already in the status line
vim.opt.showmode = false

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Keep signcolumn on by default
vim.opt.signcolumn = "yes"

-- Configure how new splits should be opened
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 8

-- Sync clipboard with system
vim.opt.clipboard = 'unnamedplus'

vim.opt.cmdheight = 1

-- Web files: 2 spaces, like Prettier
vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("web-indent", { clear = true }),
    pattern = { "javascript", "javascriptreact", "typescript", "typescriptreact", "css", "json" },
    callback = function()
        vim.opt_local.expandtab = true
        vim.opt_local.shiftwidth = 2
        vim.opt_local.tabstop = 2
        vim.opt_local.softtabstop = 2
    end,
})

-- SQL: 4 spaces, like sql-formatter
vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("sql-indent", { clear = true }),
    pattern = "sql",
    callback = function()
        vim.opt_local.expandtab = true
    end,
})
