vim.lsp.config("clangd", {
    cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
        "--header-insertion=iwyu",
    },
})
vim.lsp.config('ols', {
    cmd = { 'ols' },
    filetypes = { 'odin' },
    root_markers = { 'ols.json', '.git' },
})
vim.lsp.config('gopls', {
    cmd = { 'gopls' },
    filetypes = { 'go', 'gomod', 'gowork', 'gotmpl' },
    root_markers = { 'go.work', 'go.mod', '.git' },
    settings = {
        gopls = {
            gofumpt = true,
            staticcheck = true,
            analyses = { unusedparams = true, shadow = true },
            hints = {
                parameterNames = true,
                assignVariableTypes = true,
                compositeLiteralFields = true,
            },
            semanticTokens = true,
        },
    },
})
vim.lsp.enable({
    "rust_analyzer",
    "gopls",
    "lua_ls",
    "svelte",
    "zls",
    "clangd",
    "neocmake",
    "ols"
})

vim.api.nvim_create_autocmd("BufWritePre", {
    callback = function(args)
        vim.lsp.buf.format({
            bufnr = args.buf,
            async = false,
        })
    end,
})
