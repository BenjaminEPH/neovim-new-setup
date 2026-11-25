local starter = require("mini.starter")

-- ───────── Header (lee ascii.txt y recorta líneas vacías) ─────────
local function load_header()
    local ok, lines = pcall(vim.fn.readfile, vim.fn.stdpath("config") .. "/ascii.txt")
    if not ok then return "NVIM" end

    local function is_blank(l)
        -- U+2800 (braille vacío) = \226\160\128
        return l:gsub("\226\160\128", ""):match("^%s*$") ~= nil
    end
    while #lines > 0 and is_blank(lines[1]) do table.remove(lines, 1) end
    while #lines > 0 and is_blank(lines[#lines]) do table.remove(lines) end

    return table.concat(lines, "\n")
end

-- ───────── Layout: arte a la izquierda, menú a la derecha ─────────
local function line_width(line)
    local w = 0
    for _, u in ipairs(line) do w = w + vim.fn.strdisplaywidth(u.string) end
    return w
end

local function side_by_side(content)
    local header, body, footer = {}, {}, {}
    for _, line in ipairs(content) do
        local t = line[1] and line[1].type
        if t == "header" then
            table.insert(header, line)
        elseif t == "footer" then
            table.insert(footer, line)
        else
            table.insert(body, line)
        end
    end

    local function is_empty(l) return #l == 1 and l[1].type == "empty" end
    while #body > 0 and is_empty(body[1]) do table.remove(body, 1) end
    while #body > 0 and is_empty(body[#body]) do table.remove(body) end

    local left_w = 0
    for _, l in ipairs(header) do left_w = math.max(left_w, line_width(l)) end
    local gap = 4

    local rows = math.max(#header, #body)
    local h_off = math.floor((rows - #header) / 2)
    local b_off = math.floor((rows - #body) / 2)

    local result = {}
    for i = 1, rows do
        local left = header[i - h_off] or {}
        local right = body[i - b_off] or {}
        local line = {}
        vim.list_extend(line, left)
        table.insert(line, {
            string = string.rep(" ", left_w - line_width(left) + gap),
            type = "empty",
        })
        vim.list_extend(line, right)
        table.insert(result, line)
    end

    vim.list_extend(result, footer)
    return result
end

-- ───────── Colores (se reaplican con cada colorscheme) ─────────
local function set_hl()
    local hl = vim.api.nvim_set_hl
    hl(0, "MiniStarterHeader", { fg = "#5de4c7", bold = true })
    hl(0, "MiniStarterFooter", { fg = "#767c9d", italic = true })
    hl(0, "MiniStarterSection", { fg = "#add7ff", bold = true })
    hl(0, "MiniStarterItem", { fg = "#a6accd" })
    hl(0, "MiniStarterItemBullet", { fg = "#767c9d" })
    hl(0, "MiniStarterItemPrefix", { fg = "#fffac2" })
    hl(0, "MiniStarterQuery", { fg = "#f087bd", bold = true })
    hl(0, "MiniStarterCurrent", { fg = "#5de4c7", bold = true })
    hl(0, "MiniStarterInactive", { fg = "#4b5069" })
end
set_hl()
vim.api.nvim_create_autocmd("ColorScheme", { callback = set_hl })

-- ───────── Setup ─────────
starter.setup({
    evaluate_single = true,
    header = load_header(),
    items = {
        { name = "Find files", action = function() require("fff").find_files() end, section = "Acciones" },
        { name = "Live grep",  action = function() require("fff").live_grep() end,  section = "Acciones" },
        { name = "Explorer",   action = function() MiniFiles.open() end,            section = "Acciones" },
        { name = "Config",     action = "edit ~/.config/nvim/init.lua",             section = "Acciones" },
        starter.sections.recent_files(5, false),
        starter.sections.builtin_actions(),
    },
    content_hooks = {
        starter.gen_hook.adding_bullet(),
        starter.gen_hook.indexing("all", { "Builtin actions" }),
        side_by_side,
        starter.gen_hook.aligning("center", "center"),
    },
})
