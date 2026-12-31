return {
    "nvim-telescope/telescope.nvim",

    tag = "v0.2.2",

    dependencies = {
        "nvim-lua/plenary.nvim"
    },

    config = function()
        require('telescope').setup({})

        local preview_utils = require("telescope.previewers.utils")
        preview_utils.ts_highlighter = function(bufnr, ft)
            local lang = vim.treesitter.language.get_lang(ft) or ft
            if not lang or lang == "" then
                return false
            end

            return pcall(vim.treesitter.start, bufnr, lang)
        end

        local builtin = require('telescope.builtin')
        vim.keymap.set('n', '<leader>pf', builtin.find_files, {})
        vim.keymap.set('n', '<C-p>', builtin.git_files, {})
        vim.keymap.set('n', '<leader>pws', function()
            local word = vim.fn.expand("<cword>")
            builtin.grep_string({ search = word })
        end)
        vim.keymap.set('n', '<leader>pWs', function()
            local word = vim.fn.expand("<cWORD>")
            builtin.grep_string({ search = word })
        end)
        vim.keymap.set('n', '<leader>ps', function()
            builtin.grep_string({ search = vim.fn.input("Grep > ") })
        end)
        vim.keymap.set('n', '<leader>vh', builtin.help_tags, {})

        vim.keymap.set('n', '<leader>pg', builtin.live_grep, { desc = "Find: text, as you type" })
        vim.keymap.set('n', '<leader>pb', function()
            builtin.buffers({ sort_mru = true, ignore_current_buffer = true })
        end, { desc = "Find: open files" })
        vim.keymap.set('n', '<leader>po', function()
            builtin.oldfiles({ cwd_only = true })
        end, { desc = "Find: recent files in this project" })
        vim.keymap.set('n', '<leader>pc', builtin.git_status, { desc = "Find: changed files (git)" })
        vim.keymap.set('n', '<leader>pB', builtin.git_branches, { desc = "Find: git branches" })
        vim.keymap.set('n', '<leader>pm', builtin.lsp_document_symbols, { desc = "Find: functions in this file" })
        vim.keymap.set('n', '<leader>pd', builtin.diagnostics, { desc = "Find: errors" })
        vim.keymap.set('n', '<leader>pk', builtin.keymaps, { desc = "Find: shortcuts" })
        vim.keymap.set('n', '<leader>pr', builtin.resume, { desc = "Find: reopen last search" })
    end
}

