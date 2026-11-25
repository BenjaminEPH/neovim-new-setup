vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        local name, kind = ev.data.spec.name, ev.data.kind
        if name == "nvim-treesitter" and (kind == "install" or kind == "update") then
            if not ev.data.active then vim.cmd.packadd("nvim-treesitter") end
            vim.cmd("TSUpdate")
        end
        if name == "fff" and (kind == "install" or kind == "update") then
            if not ev.data.active then vim.cmd.packadd("fff") end
            require("fff.download").download_or_build_binary()
        end
    end,
})
vim.g.compile_mode = {}
vim.pack.add({
    { src = "https://github.com/echasnovski/mini.nvim" },
    { src = "https://github.com/neovim/nvim-lspconfig" },
    { src = "https://github.com/olivercederborg/poimandres.nvim" },
    { src = "https://github.com/swaits/zellij-nav.nvim" },
    { src = "https://github.com/dmtrKovalenko/fff" },
    { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
    { src = "https://github.com/ycdzj/auto-reload.nvim" },
    { src = "https://github.com/nvim-lua/plenary.nvim" },
    { src = "https://github.com/ej-shafran/compile-mode.nvim",    version = "latest" },
})

vim.g.fff = {
    lazy_sync = true,
}

require("mini.pick").setup()
require("mini.files").setup()
require("mini.ai").setup()
require("mini.surround").setup()
require("mini.comment").setup()
require("mini.icons").setup()
require("mini.completion").setup()
require("mini.pairs").setup()
require("mini.tabline").setup()
require("mini.bufremove").setup()
require("zellij-nav").setup({})
require("auto-reload").setup({})
require("mini.git").setup()
require("mini.diff").setup()

require("nvim-treesitter").install({ "svelte", "html", "css", "javascript", "typescript", "c", "cpp", "cmake" })
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "svelte", "html", "css", "javascript", "typescript", "c", "cpp", "cmake" },
    callback = function() vim.treesitter.start() end,
})

require("poimandres").setup()
vim.cmd.colorscheme("poimandres")

require("options")
require("keymaps")
require("lsp")
require("plugins")
require("statusline")
require("starter")
require("poimandres").setup()
vim.cmd.colorscheme("poimandres")
