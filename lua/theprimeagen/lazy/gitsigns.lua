return {
    "lewis6991/gitsigns.nvim",
    opts = {
        on_attach = function(bufnr)
            local gs = require("gitsigns")

            local function map(mode, lhs, rhs, desc)
                vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = "Git: " .. desc })
            end

            -- In diff mode keep Vim's built-in ]c / [c
            local function nav(key, direction)
                map("n", key, function()
                    if vim.wo.diff then
                        vim.cmd.normal({ key, bang = true })
                    else
                        gs.nav_hunk(direction)
                    end
                end, direction .. " hunk")
            end
            nav("]c", "next")
            nav("[c", "prev")

            map("n", "<leader>hs", gs.stage_hunk, "stage/unstage hunk")
            map("n", "<leader>hr", gs.reset_hunk, "reset hunk")
            map("v", "<leader>hs", function()
                gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
            end, "stage selected lines")
            map("v", "<leader>hr", function()
                gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
            end, "reset selected lines")
            map("n", "<leader>hp", gs.preview_hunk, "preview hunk")
            map("n", "<leader>hb", function()
                gs.blame_line({ full = true })
            end, "blame line")
            map("n", "<leader>hd", gs.diffthis, "diff this file")
        end,
    },
}
