require("theprimeagen.set")
require("theprimeagen.remap")
require("theprimeagen.lazy_init")

-- DO.not
-- DO NOT INCLUDE THIS

-- If i want to keep doing lsp debugging
-- function restart_htmx_lsp()
--     require("lsp-debug-tools").restart({ expected = {}, name = "htmx-lsp", cmd = { "htmx-lsp", "--level", "DEBUG" }, root_dir = vim.loop.cwd(), });
-- end

-- DO NOT INCLUDE THIS
-- DO.not

local augroup = vim.api.nvim_create_augroup
local ThePrimeagenGroup = augroup('ThePrimeagen', {})

local autocmd = vim.api.nvim_create_autocmd
local yank_group = augroup('HighlightYank', {})

function R(name)
    require("plenary.reload").reload_module(name)
end

vim.filetype.add({
    extension = {
        templ = 'templ',
    }
})

autocmd('TextYankPost', {
    group = yank_group,
    pattern = '*',
    callback = function()
        (vim.hl.hl_op or vim.hl.on_yank)({
            higroup = 'IncSearch',
            timeout = 40,
        })
    end,
})

autocmd("BufWritePre", {
    group = ThePrimeagenGroup,
    callback = function()
        if vim.bo.buftype ~= "" or not vim.bo.modifiable or vim.bo.filetype == "markdown" then
            return
        end
        local pos = vim.fn.getpos(".")
        vim.cmd([[keeppatterns %s/\s\+$//e]])
        vim.fn.setpos(".", pos)
    end,
})

-- Keep the transparent background from ColorMyPencils() whenever a colorscheme is (re)applied.
autocmd('ColorScheme', {
    group = ThePrimeagenGroup,
    callback = function()
        vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
        vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
    end,
})

local active_scheme = "rose-pine-moon"
autocmd('BufEnter', {
    group = ThePrimeagenGroup,
    callback = function()
        local scheme = vim.bo.filetype == "zig" and "tokyonight-night" or "rose-pine-moon"
        if scheme ~= active_scheme then
            active_scheme = scheme
            pcall(vim.cmd.colorscheme, scheme)
        end
    end
})
pcall(vim.cmd.colorscheme, active_scheme)


local function show_diagnostic(_, bufnr)
    vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor" })
end

autocmd('LspAttach', {
    group = ThePrimeagenGroup,
    callback = function(e)
        local opts = { buffer = e.buf }
        vim.keymap.set("n", "gd", function() vim.lsp.buf.definition() end, opts)
        vim.keymap.set("n", "K", function() vim.lsp.buf.hover() end, opts)
        vim.keymap.set("n", "<leader>vws", function() vim.lsp.buf.workspace_symbol() end, opts)
        vim.keymap.set("n", "<leader>vd", function() vim.diagnostic.open_float() end, opts)
        vim.keymap.set("n", "<leader>vca", function() vim.lsp.buf.code_action() end, opts)
        vim.keymap.set("n", "<leader>vrr", function() vim.lsp.buf.references() end, opts)
        vim.keymap.set("n", "<leader>vrn", function() vim.lsp.buf.rename() end, opts)
        vim.keymap.set("i", "<C-h>", function() vim.lsp.buf.signature_help() end, opts)
        vim.keymap.set("n", "[d", function() vim.diagnostic.jump({ count = -1, on_jump = show_diagnostic }) end, opts)
        vim.keymap.set("n", "]d", function() vim.diagnostic.jump({ count = 1, on_jump = show_diagnostic }) end, opts)
    end
})

vim.g.netrw_browse_split = 0
vim.g.netrw_banner = 0
vim.g.netrw_winsize = 25
