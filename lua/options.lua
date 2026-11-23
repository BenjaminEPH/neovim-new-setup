vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Números
vim.opt.number = true
vim.opt.relativenumber = true

-- Indentación
vim.opt.expandtab = true
vim.opt.shiftwidth = 4
vim.opt.tabstop = 4

-- Interfaz
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
vim.opt.cursorline = true

-- Navegación
vim.opt.scrolloff = 8
vim.opt.mouse = "a"
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Búsqueda
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Clipboard
vim.opt.clipboard = "unnamedplus"

-- LSP
vim.diagnostic.config({
    virtual_lines = { current_line = true },
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "",
            [vim.diagnostic.severity.WARN]  = "",
            [vim.diagnostic.severity.INFO]  = "",
            [vim.diagnostic.severity.HINT]  = "",
        },
    },
    underline = true,
    update_in_insert = false,
    severity_sort = true,
    float = { border = "rounded", source = true },
})
vim.o.autoread = true

-- Status line
vim.opt.laststatus = 3
vim.opt.showmode = false
