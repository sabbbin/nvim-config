return {
    "neovim/nvim-lspconfig",
    dependencies = {
        "stevearc/conform.nvim",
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
    },

    config = function()
        -- User-installed Ruby gems (bundle, rubocop, ruby-lsp, ...) live in Gem.user_dir/bin,
        -- which is often not on PATH. Add it inside Neovim so LSP subprocesses can find them.
        local gem_bindir = vim.trim(vim.fn.system([[ruby -e 'print File.join(Gem.user_dir, "bin")' ]]))
        if gem_bindir ~= "" and vim.fn.isdirectory(gem_bindir) == 1
            and not vim.env.PATH:find(gem_bindir, 1, true) then
            vim.env.PATH = gem_bindir .. ":" .. vim.env.PATH
        end

        local cmp = require('cmp')
        local cmp_lsp = require("cmp_nvim_lsp")
        local capabilities = vim.tbl_deep_extend(
            "force",
            {},
            vim.lsp.protocol.make_client_capabilities(),
            cmp_lsp.default_capabilities())

        require("fidget").setup({})
        require("mason").setup()

        -- Shared by every server. Per-server settings below are merged on top of
        -- the defaults shipped with nvim-lspconfig.
        vim.lsp.config("*", { capabilities = capabilities })

        vim.lsp.config("lua_ls", {
            settings = {
                Lua = {
                    runtime = { version = "LuaJIT" },
                    diagnostics = { globals = { "vim" } },
                    workspace = {
                        library = { vim.env.VIMRUNTIME },
                        checkThirdParty = false,
                    },
                },
            },
        })

        vim.lsp.config("zls", {
            settings = {
                zls = {
                    enable_inlay_hints = true,
                    enable_snippets = true,
                    warn_style = true,
                },
            },
        })
        vim.g.zig_fmt_parse_errors = 0
        vim.g.zig_fmt_autosave = 0

        local servers = {
            "lua_ls",
            "ruby_lsp",
            "rust_analyzer",
            "vtsls",
            "vue_ls",
            "tailwindcss",
            "pyright",
            "ruff",
            "eslint",
        }
        -- Mason builds gopls with Go, so skip it on machines without Go
        if vim.fn.executable("go") == 1 then
            table.insert(servers, "gopls")
        end

        require("mason-lspconfig").setup({
            ensure_installed = servers,
            automatic_enable = {
                -- conform.nvim already runs stylua; no need for it as an LSP too
                exclude = { "stylua" },
            },
        })

        local vue_language_server_path = vim.fn.stdpath("data")
            .. "/mason/packages/vue-language-server/node_modules/@vue/language-server"
        vim.lsp.config("vtsls", {
            filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
            settings = {
                vtsls = {
                    tsserver = {
                        globalPlugins = {
                            {
                                name = "@vue/typescript-plugin",
                                location = vue_language_server_path,
                                languages = { "vue" },
                                configNamespace = "typescript",
                            },
                        },
                    },
                },
            },
        })

        -- ruby-lsp normally builds a composed bundle from the project's Gemfile.lock.
        -- Bundler 1.x crashes on Ruby 3.2+ (`untaint` was removed), so for those legacy
        -- lockfiles set BUNDLE_GEMFILE to skip composed-bundle setup and boot in degraded
        -- (syntax-level) mode instead of failing to start.
        vim.lsp.config("ruby_lsp", {
            init_options = { formatter = "none" },
            cmd = function(dispatchers, config)
                local root = config.root_dir
                local env = vim.tbl_extend("force", {}, vim.env)
                local lock = root and root .. "/Gemfile.lock"
                if lock and vim.fn.filereadable(lock) == 1 then
                    local lines = vim.fn.readfile(lock)
                    for i, line in ipairs(lines) do
                        if line:match("^BUNDLED WITH%s*$") then
                            local ver = tonumber((lines[i + 1] or ""):match("(%d+)"))
                            if ver and ver < 2 then
                                env.BUNDLE_GEMFILE = root .. "/Gemfile"
                            end
                            break
                        end
                    end
                end
                return vim.lsp.rpc.start({ "ruby-lsp" }, dispatchers, {
                    cwd = config.cmd_cwd or root,
                    env = env,
                })
            end,
        })
        vim.lsp.enable("ruby_lsp")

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
                { name = 'path' },
            }, {
                { name = 'buffer' },
            })
        })

        cmp.setup.cmdline({ "/", "?" }, {
            mapping = cmp.mapping.preset.cmdline(),
            sources = { { name = "buffer" } },
        })
        cmp.setup.cmdline(":", {
            mapping = cmp.mapping.preset.cmdline(),
            sources = cmp.config.sources({ { name = "path" } }, { { name = "cmdline" } }),
        })

        vim.diagnostic.config({
            -- update_in_insert = true,
            virtual_text = true,
            float = {
                focusable = false,
                style = "minimal",
                border = "rounded",
                source = true,
                header = "",
                prefix = "",
            },
        })
    end
}
