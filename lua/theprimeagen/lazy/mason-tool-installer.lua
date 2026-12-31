return {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "williamboman/mason.nvim" },
    config = function()
        -- Non-LSP CLI tools (formatters/linters). LSP servers are installed via
        -- mason-lspconfig.ensure_installed in lsp.lua.
        require("mason-tool-installer").setup({
            ensure_installed = {
                "djlint",
                "prettierd",
                "rubocop",
                "stylua",
                "shfmt",
                "taplo",
            },
            auto_update = false,
            run_on_start = true,
        })
    end,
}
