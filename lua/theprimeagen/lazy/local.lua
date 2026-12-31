local local_plugins = {
	{
		"ThePrimeagen/99",
		config = function()
			local _99 = require("99")
			_99.setup({
				provider = _99.Providers.CursorAgentProvider,
				show_in_flight_requests = true,
				md_files = {
					"AGENT.md",
					"AGENTS.md",
				},
				completion = {
					custom_rules = (function()
						local rules = {}
						local dir = vim.fn.expand("~/personal/skills/skills/")
						if vim.fn.isdirectory(dir) == 1 then
							table.insert(rules, dir)
						end
						return rules
					end)(),
					source = "cmp",
				},
				model = "cursor-grok-4.6-xhigh-fast",
			})
			vim.keymap.set("n", "<leader>9s", function()
				_99.search()
			end)
			vim.keymap.set("v", "<leader>9vv", function()
				_99.visual()
			end)
			vim.keymap.set("v", "<leader>9vp", function()
				_99.visual_prompt()
			end)
			vim.keymap.set("n", "<leader>9x", function()
				_99.stop_all_requests()
			end)
			vim.keymap.set("n", "<leader>9i", function()
				_99.info()
			end)
			vim.keymap.set("n", "<leader>9l", function()
				_99.view_logs()
			end)
			vim.keymap.set("n", "<leader>9n", function()
				_99.next_request_logs()
			end)
			vim.keymap.set("n", "<leader>9p", function()
				_99.prev_request_logs()
			end)
		end,
	},

	{
		"ThePrimeagen/harpoon",
		branch = "harpoon2",
		dependencies = { "nvim-lua/plenary.nvim" },
		config = function()
			local harpoon = require("harpoon")

			harpoon:setup()

			vim.keymap.set("n", "<leader>A", function()
				harpoon:list():prepend()
			end)
			vim.keymap.set("n", "<leader>a", function()
				harpoon:list():add()
			end)
			vim.keymap.set("n", "<C-e>", function()
				harpoon.ui:toggle_quick_menu(harpoon:list())
			end)

			vim.keymap.set("n", "<M-1>", function()
				harpoon:list():select(1)
			end)
			vim.keymap.set("n", "<M-2>", function()
				harpoon:list():select(2)
			end)
			vim.keymap.set("n", "<M-3>", function()
				harpoon:list():select(3)
			end)
			vim.keymap.set("n", "<M-4>", function()
				harpoon:list():select(4)
			end)
		end,
	},

}

local refactoring_dir = vim.fn.expand("~/personal/refactoring.nvim")
if vim.fn.isdirectory(refactoring_dir) == 1 then
	table.insert(local_plugins, {
		dir = refactoring_dir,
		dependencies = { "lewis6991/async.nvim" },
		config = function()
			local keymap = vim.keymap
			local refactor = require("refactoring")
			local debug = require("refactoring.debug")

			keymap.set({ "n", "x" }, "<leader>re", function()
				return refactor.extract_func()
			end, { desc = "Extract Function", expr = true })
			keymap.set({ "n", "x" }, "<leader>rE", function()
				return refactor.extract_func_to_file()
			end, { desc = "Extract Function To File", expr = true })
			keymap.set({ "n", "x" }, "<leader>rv", function()
				return refactor.extract_var()
			end, { desc = "Extract Variable", expr = true })
			keymap.set({ "n", "x" }, "<leader>ri", function()
				return refactor.inline_var()
			end, { desc = "Inline Variable", expr = true })
			keymap.set({ "n", "x" }, "<leader>rI", function()
				return refactor.inline_func()
			end, { desc = "Inline Function", expr = true })
			keymap.set({ "n", "x" }, "<leader>rs", function()
				refactor.select_refactor()
			end, { desc = "Select Refactor" })

			keymap.set("n", "<leader>rpv", function()
				return debug.print_var { output_location = "below" } .. "iw"
			end, { desc = "Debug Print Var Below", expr = true })
			keymap.set("x", "<leader>rpv", function()
				return debug.print_var { output_location = "below" }
			end, { desc = "Debug Print Var Below", expr = true })
			keymap.set({ "n", "x" }, "<leader>rpe", function()
				return debug.print_exp { output_location = "below" }
			end, { desc = "Debug Print Expression", expr = true })
			keymap.set("n", "<leader>rpl", function()
				return debug.print_loc { output_location = "below" }
			end, { desc = "Debug Print Location", expr = true })
			keymap.set("x", "<leader>rpc", function()
				return debug.cleanup { restore_view = true }
			end, { desc = "Debug Print Cleanup", expr = true })
		end,
	})
end

return local_plugins
