-- Guardar
vim.keymap.set("n", "<leader>w", "<cmd>write<cr>", { desc = "Save file" })

-- Buscar
vim.keymap.set("n", "<leader>fb", MiniPick.builtin.buffers, { desc = "Find buffers" })

-- Explorador
vim.keymap.set("n", "<leader>e", MiniFiles.open, { desc = "Explorer" })
vim.keymap.set("n", "<leader>q", "<cmd>quit<cr>", { desc = "Quit" })

-- Code actions
vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Actions" })

-- Zellij actions
local nav = require("zellij-nav")
local map = vim.keymap.set
map("n", "<C-h>", nav.left_tab, { desc = "Left (nvim/Zellij/tab)" })
map("n", "<C-j>", nav.down, { desc = "Down (nvim/Zellij)" })
map("n", "<C-k>", nav.up, { desc = "Up (nvim/Zellij)" })
map("n", "<C-l>", nav.right_tab, { desc = "Right (nvim/Zellij/tab)" })

--- FFF File search
local fff = function(fn, opts)
    return function() require("fff")[fn](opts) end
end

vim.keymap.set("n", "<leader>ff", fff("find_files"), { desc = "FFFind files" })
vim.keymap.set("n", "<leader>fg", fff("live_grep"), { desc = "Live grep" })
vim.keymap.set({ "n", "x" }, "<leader>fw", fff("live_grep_under_cursor"), { desc = "Find word/selection" })

--- Move through active buffers
map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next Buffer" })
map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Past Buffer" })
map("n", "<leader>bd", function() require("mini.bufremove").delete(0, false) end, { desc = "Close Buffer" })


--- Error Handling
map("n", "<C-x>", vim.diagnostic.open_float, { desc = "Ver error de la línea" })
map("n", "<C-z>", vim.diagnostic.setloclist, { desc = "Lista de errores del archivo" })

--- Compile and Recompile modes
vim.keymap.set("n", "<leader>cc", "<cmd>Compile<cr>", { desc = "Compile" })
vim.keymap.set("n", "<leader>cr", "<cmd>Recompile<cr>", { desc = "Recompile" })
