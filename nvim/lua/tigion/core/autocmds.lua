-- AUTOCOMMANDS (EVENT HANDLERS)
--
-- See `:h lua-guide-autocommands`, `:h autocmd`, `:h nvim_create_autocmd()`

-- Sync clipboard between OS and Neovim. Schedule the setting after `UIEnter` because it can
-- increase startup-time. Remove this option if you want your OS clipboard to remain independent.
-- See `:h 'clipboard'`
vim.api.nvim_create_autocmd("UIEnter", {
	callback = function()
		vim.o.clipboard = "unnamedplus"
	end,
})

-- Highlight when yanking (copying) text.
-- Try it with `yap` in normal mode. See `:h vim.hl.hl_op()`
vim.api.nvim_create_autocmd("TextYankPost", {
	desc = "Highlight when yanking (copying) text",
	callback = function()
		vim.hl.hl_op({ higroup = "Visual" })
	end,
})

-- Go to last cursor location when opening a buffer
-- Inspired by: https://github.com/LazyVim/LazyVim/blob/f9dadc11b39fb0b027473caaab2200b35c9f0c8b/lua/lazyvim/config/autocmds.lua#L31C1-L46C3
vim.api.nvim_create_autocmd("BufReadPost", {
	desc = "Go to last cursor location when opening a buffer",
	group = vim.api.nvim_create_augroup("go_to_last_location", { clear = true }),
	callback = function(args)
		-- Don't fire twice for the same buffer
		if vim.b[args.buf].got_last_location then
			return
		end
		vim.b[args.buf].got_last_location = true

		-- Get last cursor position
		local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
		local line_count = vim.api.nvim_buf_line_count(args.buf)

		-- Restore cursor position if valid
		if mark[1] > 0 and mark[1] <= line_count then
			-- v1
			vim.api.nvim_win_set_cursor(0, mark)

			-- v2: with zz
			-- vim.api.nvim_win_set_cursor(0, mark)
			-- vim.cmd('keepjumps normal! zz')

			-- v3: with zz (old version with delay)
			-- vim.api.nvim_buf_call(args.buf, function()
			--   vim.api.nvim_win_set_cursor(0, mark)
			--   -- NOTE: `zz` needs a short delay in order to work in splits.
			--   vim.defer_fn(function() vim.cmd('keepjumps normal! zz') end, 10)
			-- end)
		end
	end,
})

-- Sets filetype bash for sh files with bash shebang.
vim.api.nvim_create_autocmd("FileType", {
	desc = "Sets filetype bash for sh files with bash shebang",
	group = vim.api.nvim_create_augroup("set_bash_filetype_for_sh_files", { clear = true }),
	pattern = "sh",
	callback = function(args)
		-- Gets the first line of the buffer (shebang line).
		local shebang_line = vim.api.nvim_buf_get_lines(args.buf, 0, 1, false)[1]
		if shebang_line and shebang_line:match("^#!.*[/ ]bash") then
			vim.bo.filetype = "bash"
		end
	end,
})

-- Show LSP progress bar in supporting terminals (e.g., Ghostty, Tmux).
vim.api.nvim_create_autocmd("LspProgress", {
	desc = "Show LSP progress in supporting terminals.",
	group = vim.api.nvim_create_augroup("lsp_progress", { clear = true }),
	callback = function(args)
		local value = args.data.params.value
		local status = value.kind == "end" and 0 or 1
		local percent = value.percentage or 0
		local osc_seq = string.format("\27]9;4;%d;%d\a", status, percent)

		if os.getenv("TMUX") then
			-- If running inside Tmux, wrap the OSC sequence in the appropriate escape codes.
			-- `set -g allow-passthrough on` must be set in tmux config for this to work.
			osc_seq = string.format("\27Ptmux;\27%s\27\\", osc_seq)
		end

		io.stdout:write(osc_seq)
		io.stdout:flush()
	end,
})

-- Reset LSP progress bar in supporting terminals (e.g., Ghostty, Tmux)
-- when exiting Neovim.
vim.api.nvim_create_autocmd({ "VimLeavePre", "ExitPre" }, {
	callback = function()
		local status = 0
		local percent = 100
		local osc_seq = string.format("\27]9;4;%d;%d\a", status, percent)

		if os.getenv("TMUX") then
			-- If running inside Tmux, wrap the OSC sequence in the appropriate escape codes.
			-- `set -g allow-passthrough on` must be set in tmux config for this to work.
			osc_seq = string.format("\27Ptmux;\27%s\27\\", osc_seq)
		end

		io.stdout:write(osc_seq)
		io.stdout:flush()
	end,
})
