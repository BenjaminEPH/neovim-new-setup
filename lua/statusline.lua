local sl = require("mini.statusline")

-- Nombres de los LSP activos en el buffer (ej: " gopls")
local function lsp_names(trunc_width)
    if sl.is_truncated(trunc_width) then return "" end
    local names = {}
    for _, c in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
        table.insert(names, c.name)
    end
    if #names == 0 then return "" end
    return " " .. table.concat(names, ",")
end

-- Indicador de grabación de macro (ej: "REC @q")
local function recording()
    local reg = vim.fn.reg_recording()
    return reg ~= "" and ("REC @" .. reg) or ""
end

-- Línea:columna  porcentaje
local function location()
    return "%l:%v  %p%%"
end

-- Colores: toman el fg de cada Diagnostic* y el fondo de Devinfo
local function set_diag_hl()
    local bg = vim.api.nvim_get_hl(0, { name = "MiniStatuslineDevinfo", link = false }).bg
    local map = {
        Error = "DiagnosticError",
        Warn  = "DiagnosticWarn",
        Info  = "DiagnosticInfo",
        Hint  = "DiagnosticHint",
    }
    for name, src in pairs(map) do
        local fg = vim.api.nvim_get_hl(0, { name = src, link = false }).fg
        vim.api.nvim_set_hl(0, "MiniStatuslineDiag" .. name, { fg = fg, bg = bg })
    end
end
set_diag_hl()
vim.api.nvim_create_autocmd("ColorScheme", { callback = set_diag_hl })

-- Refrescar al cambiar los diagnósticos
vim.api.nvim_create_autocmd("DiagnosticChanged", {
    callback = function() vim.cmd("redrawstatus") end,
})

-- Contador: " 2   5" (solo muestra los que son > 0)
local function diag_counter()
    local counts = vim.diagnostic.count(0)
    local S = vim.diagnostic.severity
    local items = {
        { S.ERROR, "Error", "" },
        { S.WARN,  "Warn",  "" },
        { S.INFO,  "Info",  "" },
        { S.HINT,  "Hint",  "" },
    }
    local parts = {}
    for _, it in ipairs(items) do
        local n = counts[it[1]]
        if n and n > 0 then
            table.insert(parts, ("%%#MiniStatuslineDiag%s#%s %d"):format(it[2], it[3], n))
        end
    end
    if #parts == 0 then return "" end
    -- Al final, volver al color base del grupo
    return table.concat(parts, " ") .. "%#MiniStatuslineDevinfo#"
end
sl.setup({
    use_icons = true,
    content = {
        active = function()
            local mode, mode_hl = sl.section_mode({ trunc_width = 120 })
            local git           = sl.section_git({ trunc_width = 40 })
            local diff          = sl.section_diff({ trunc_width = 75 })
            local diagnostics   = diag_counter()
            local filename      = sl.section_filename({ trunc_width = 140 })
            local fileinfo      = sl.section_fileinfo({ trunc_width = 120 })
            local search        = sl.section_searchcount({ trunc_width = 75 })

            return sl.combine_groups({
                { hl = mode_hl,                  strings = { mode } },
                { hl = "MiniStatuslineDevinfo",  strings = { git, diff } },
                { hl = "MiniStatuslineFilename", strings = { filename } },
                "%<", -- aquí se corta si falta espacio
                "%=", -- separador izquierda | derecha
                { hl = "DiagnosticWarn",         strings = { recording() } },
                { hl = "MiniStatuslineDevinfo",  strings = { diagnostics, lsp_names(90) } },
                { hl = "MiniStatuslineFileinfo", strings = { fileinfo } },
                { hl = mode_hl,                  strings = { search, location() } },
            })
        end,
    },
})
