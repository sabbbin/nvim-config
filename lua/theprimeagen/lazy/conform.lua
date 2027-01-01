return {
	"stevearc/conform.nvim",
	opts = {},
	config = function()
		require("conform").setup({
			format_on_save = {
				timeout_ms = 5000,
                lsp_format = "fallback",
			},
			formatters_by_ft = {
				c = { "clang-format" },
				cpp = { "clang-format" },
				lua = { "stylua" },
				go = { "gofmt" },
				odin = { "odinfmt" },
				python = { "ruff_format" },
				javascript = { "prettierd", "prettier", stop_after_first = true },
				typescript = { "prettierd", "prettier", stop_after_first = true },
				javascriptreact = { "prettierd", "prettier", stop_after_first = true },
				typescriptreact = { "prettierd", "prettier", stop_after_first = true },
				vue = { "prettierd", "prettier", stop_after_first = true },
				html = { "prettierd", "prettier", stop_after_first = true },
				css = { "prettierd", "prettier", stop_after_first = true },
				scss = { "prettierd", "prettier", stop_after_first = true },
				json = { "prettierd", "prettier", stop_after_first = true },
				yaml = { "prettierd", "prettier", stop_after_first = true },
				markdown = { "prettierd", "prettier", stop_after_first = true },
				ruby = { "rubocop" },
				eruby = { "erb_format" },
				elixir = { "mix" },
				htmldjango = { "djlint" },
				toml = { "taplo" },
				sh = { "shfmt" },
			},
			formatters = {
				["clang-format"] = {
					prepend_args = { "-style=file", "-fallback-style=LLVM" },
				},
				rubocop = function(bufnr)
					-- Use the project's own rubocop when its Gemfile.lock has one
					local lock = vim.fs.find("Gemfile.lock", {
						upward = true,
						path = vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)),
					})[1]
					if lock and table.concat(vim.fn.readfile(lock), "\n"):find("\n    rubocop %(") then
						return { command = "bundle", prepend_args = { "exec", "rubocop" } }
					end
					return {}
				end,
			},
		})
	end,
}
