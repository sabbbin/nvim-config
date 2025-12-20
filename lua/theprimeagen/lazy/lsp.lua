return {
    "neovim/nvim-lspconfig",
    dependencies = {
        "williamboman/mason.nvim",
        "williamboman/mason-lspconfig.nvim",
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",
        "hrsh7th/cmp-cmdline",
        "hrsh7th/nvim-cmp",
        "L3MON4D3/LuaSnip",
        "saadparwaiz1/cmp_luasnip",
        "j-hui/fidget.nvim",
        "mfussenegger/nvim-dap-python",
        "HallerPatrick/py_lsp.nvim",
        "mfussenegger/nvim-dap"
    },

    config = function()
        local cmp = require('cmp')
        local cmp_lsp = require("cmp_nvim_lsp")
        local capabilities = vim.tbl_deep_extend(
            "force",
            {},
            vim.lsp.protocol.make_client_capabilities(),
            cmp_lsp.default_capabilities())

        require("fidget").setup({})
        require("mason").setup()
        require("mason-lspconfig").setup({
            ensure_installed = { 'ts_ls', 'eslint', 'lua_ls', 'tailwindcss', 'pyright',
                'cssls', 'html', 'mdx_analyzer', 'sqlls', 'yamlls',
                'ruff', 'pylsp' },

            handlers = {
                function(server_name) -- default handler (optional)
                    require("lspconfig")[server_name].setup {
                        capabilities = capabilities
                    }
                end,
                ["py_lsp"] = function()
                    local lspconfig = require("lspconfig")
                    lspconfig.py_lsp.setup({
                        source_strategies = { "venv", "default", "system" },
                        python_path = vim.fn.getcwd() .. "/.venv/bin/python", -- explicitly point to venv
                        capabilities = capabilities,
                        on_attach = on_attach,
                        pylsp_plugins = {
                            autopep8 = {
                                enabled = true
                            },
                            pyls_mypy = {
                                enabled = true
                            },
                            pyls_isort = {
                                enabled = true
                            },
                            flake8 = {
                                enabled = true,
                                executable = ".venv/bin/flake8",
                            },
                        },

                    })
                end,

                ["volar"] = function()
                    local lspconfig = require("lspconfig")
                    lspconfig.volar.setup({
                        init_options = {
                            vue = {
                                hybridMode = false,

                            },
                        },
                        capabilities = capabilities,
                        filetypes = { "vue" }, -- 🔑 IMPORTANT
                        settings = {
                            typescript = {
                                inlayHints = {
                                    enumMemberValues = {
                                        enabled = true,
                                    },
                                    functionLikeReturnTypes = {
                                        enabled = true,
                                    },
                                    propertyDeclarationTypes = {
                                        enabled = true,
                                    },
                                    parameterTypes = {
                                        enabled = true,
                                        suppressWhenArgumentMatchesName = true,
                                    },
                                    variableTypes = {
                                        enabled = true,
                                    },
                                },
                            },
                        },
                    })
                end,

                ["ts_ls"] = function()
                    lspconfig["ts_ls"].setup({
                        init_options = {
                            plugins = {
                                {
                                    name = "@vue/typescript-plugin",
                                    location = vim.fn.stdpath 'data' ..
                                    '/mason/packages/vue-language-server/node_modules/@vue/language-server',
                                    languages = { "vue" },
                                },
                            },
                        },
                        filetypes = {
                            "javascript",
                            "typescript",
                            "vue",
                        },
                        settings = {
                            typescript = {
                                tsserver = {
                                    useSyntaxServer = false,
                                },
                                inlayHints = {
                                    includeInlayParameterNameHints = 'all',
                                    includeInlayParameterNameHintsWhenArgumentMatchesName = true,
                                    includeInlayFunctionParameterTypeHints = true,
                                    includeInlayVariableTypeHints = true,
                                    includeInlayVariableTypeHintsWhenTypeMatchesName = true,
                                    includeInlayPropertyDeclarationTypeHints = true,
                                    includeInlayFunctionLikeReturnTypeHints = true,
                                    includeInlayEnumMemberValueHints = true,
                                },
                            },
                        },
                    })
                end,

                ["lua_ls"] = function()
                    local lspconfig = require("lspconfig")
                    lspconfig.lua_ls.setup {
                        capabilities = capabilities,
                        settings = {
                            Lua = {
                                diagnostics = {
                                    globals = { "vim", "it", "describe", "before_each", "after_each" },
                                },
                                completion = {
                                    callSnippet = "Replace",
                                },
                            }
                        }
                    }
                end,
            }
        })

        local cmp_select = { behavior = cmp.SelectBehavior.Select }

        cmp.setup({
            snippet = {
                expand = function(args)
                    require('luasnip').lsp_expand(args.body) -- For `luasnip` users.
                end,
            },
            mapping = cmp.mapping.preset.insert({
                ['<C-p>'] = cmp.mapping.select_prev_item(cmp_select),
                ['<C-n>'] = cmp.mapping.select_next_item(cmp_select),
                ['<C-y>'] = cmp.mapping.confirm({ select = true }),
                ["<C-Space>"] = cmp.mapping.complete(),
            }),
            sources = cmp.config.sources({
                { name = 'nvim_lsp' },
                { name = 'luasnip' }, -- For luasnip users.
            }, {
                { name = 'buffer' },
            })
        })

        vim.diagnostic.config({
            -- update_in_insert = true,
            float = {
                focusable = false,
                style = "minimal",
                border = "rounded",
                source = "always",
                header = "",
                prefix = "",
            },
        })
    end
}
