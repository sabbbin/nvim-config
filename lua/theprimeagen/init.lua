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
        vim.highlight.on_yank({
            higroup = 'IncSearch',
            timeout = 40,
        })
    end,
})

autocmd({ "BufWritePre" }, {
    group = ThePrimeagenGroup,
    pattern = "*",
    command = [[%s/\s\+$//e]],
})

autocmd('LspAttach', {
    group = ThePrimeagenGroup,
    callback = function(e)
        local opts = { buffer = e.buf }
        vim.keymap.set("n", "gd", function() vim.lsp.buf.definition() end, opts)
        vim.keymap.set("n", "gr", function() vim.lsp.buf.references() end, opts)
        vim.keymap.set("n", "ds", function() vim.lsp.buf.document_symbol() end, opts)
        vim.keymap.set("n", "K", function() vim.lsp.buf.hover() end, opts)
        vim.keymap.set("n", "ws", function() vim.lsp.buf.workspace_symbol() end, opts)
        vim.keymap.set("n", "<leader>cd", function() vim.diagnostic.open_float() end, opts)
        vim.keymap.set("n", "<leader>vc", function()
            local diag = vim.diagnostic.get(0, { lnum = vim.fn.line('.') - 1 })
            if diag and diag[1] then
                vim.fn.setreg('+', diag[1].message) -- System clipboard
                print("Copied diagnostic msg ")
            else
                print("No diagnostic found.")
            end
        end, { desc = "Copy diagnostic message", noremap = true, silent = true })
        vim.keymap.set("n", "<leader>ca", function()
            vim.lsp.buf.code_action({
                context = {
                    only = { "quickfix", "source.fixAll" },
                },
            })
        end, { desc = "Code action (fix)", silent = true })

        vim.keymap.set("n", "<leader>crj", function()
            vim.lsp.buf.code_action({
                context = {
                    only = { "refactor" },
                },
            })
        end, { desc = "Refactor", silent = true })
        vim.keymap.set("n", "<leader>vrr", function() vim.lsp.buf.references() end, opts)
        vim.keymap.set("n", "<leader>vrn", function() vim.lsp.buf.rename() end, opts)
        vim.keymap.set("i", "<C-h>", function() vim.lsp.buf.signature_help() end, opts)

        vim.keymap.set("n", "[d", function() vim.diagnostic.goto_next() end, opts)
        vim.keymap.set("n", "]d", function() vim.diagnostic.goto_prev() end, opts)
        vim.keymap.set("n", "<leader>dq", function() vim.diagnostic.setloclist() end, opts)
        vim.keymap.set("n", "<leader>wq", function() vim.diagnostic.setqflist() end, opts)


        vim.keymap.set("n", "]t", function() require("todo-comments").jump_next() end, { desc = "Next todo comment" })
        vim.keymap.set("n", "[t", function() require("todo-comments").jump_prev() end, { desc = "Prev todo comment" })
        vim.keymap.set("n", "<leader>st", "<cmd>TodoTelescope<cr>", { desc = "Search todos" })

        vim.keymap.set("n", "<leader>rs", ":LspRestart<CR>",{
            desc="Restart Lsp"
        })

        keymap.set("n", "<leader>rn", vim.lsp.buf.rename,{
            desc="smart rename"
        })


    end
})

vim.g.netrw_browse_split = 0
vim.g.netrw_banner = 0
vim.g.netrw_winsize = 25
