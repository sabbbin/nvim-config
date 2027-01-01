return {
	"echasnovski/mini.files",
	version = false,
	dependencies = { "echasnovski/mini.icons" },
	keys = {
		{
			"<leader>E",
			function()
				local mf = require("mini.files")
				if not mf.close() then
					local buf = vim.api.nvim_buf_get_name(0)
					local path = (buf ~= "" and vim.fn.filereadable(buf) == 1) and buf or vim.uv.cwd()
					mf.open(path, false)
				end
			end,
			desc = "Explorer (mini.files)",
		},
	},
	opts = {
		options = {
			-- Deleted files go to ~/.local/share/nvim/mini.files/trash
			permanent_delete = false,
		},
		windows = {
			preview = true,
			width_focus = 30,
			width_preview = 60,
		},
	},
	config = function(_, opts)
		local mf = require("mini.files")
		mf.setup(opts)

		-- Folders that are never useful in the quickfix list
		local skip = {
			[".git"] = true,
			[".next"] = true,
			[".venv"] = true,
			["__pycache__"] = true,
			["node_modules"] = true,
		}

		local function collect_files(path, out)
			local uv = vim.uv
			local stat = uv.fs_stat(path)
			if not stat then
				return
			end
			if stat.type == "file" then
				table.insert(out, path)
				return
			end
			if stat.type ~= "directory" then
				return
			end
			local handle = uv.fs_scandir(path)
			if not handle then
				return
			end
			while true do
				local name, t = uv.fs_scandir_next(handle)
				if not name then
					break
				end
				local child = path .. "/" .. name
				if t == "directory" then
					if not skip[name] then
						collect_files(child, out)
					end
				elseif t == "file" then
					table.insert(out, child)
				end
			end
		end

		vim.api.nvim_create_autocmd("User", {
			pattern = "MiniFilesBufferCreate",
			callback = function(args)
				vim.keymap.set("n", "<CR>", function()
					mf.go_in({ close_on_file = true })
				end, { buffer = args.data.buf_id, desc = "Open and close explorer" })

				vim.keymap.set("n", "<C-q>", function()
					local entry = mf.get_fs_entry()
					if not entry then
						return
					end
					local files = {}
					collect_files(entry.path, files)
					table.sort(files)
					if #files == 0 then
						return
					end
					vim.fn.setqflist({}, " ", {
						title = "mini.files: " .. vim.fn.fnamemodify(entry.path, ":."),
						items = vim.tbl_map(function(p)
							return { filename = p }
						end, files),
					})
					mf.close()
					vim.cmd("copen")
				end, { buffer = args.data.buf_id, desc = "Nested files to quickfix" })
			end,
		})
	end,
}
