local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

-- Highlight on yank
autocmd("TextYankPost", {
	group = augroup("highlight_yank", { clear = true }),
	callback = function()
		vim.hl.on_yank()
	end,
})

-- Resize splits when window is resized
autocmd("VimResized", {
	group = augroup("resize_splits", { clear = true }),
	callback = function()
		vim.cmd("tabdo wincmd =")
	end,
})

-- Go to last location when opening a buffer
autocmd("BufReadPost", {
	group = augroup("last_loc", { clear = true }),
	callback = function()
		local mark = vim.api.nvim_buf_get_mark(0, '"')
		local lcount = vim.api.nvim_buf_line_count(0)
		if mark[1] > 0 and mark[1] <= lcount then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})

-- Close some filetypes with <q>
autocmd("FileType", {
	group = augroup("close_with_q", { clear = true }),
	pattern = { "help", "man", "qf", "checkhealth", "lspinfo" },
	callback = function(event)
		vim.bo[event.buf].buflisted = false
		vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = event.buf, silent = true })
	end,
})

-- Auto create dir when saving a file
autocmd("BufWritePre", {
	group = augroup("auto_create_dir", { clear = true }),
	callback = function(event)
		if event.match:match("^%w%w+://") then
			return
		end
		local file = vim.uv.fs_realpath(event.match) or event.match
		vim.fn.mkdir(vim.fn.fnamemodify(file, ":p:h"), "p")
	end,
})

-- Organize Go imports before saving
autocmd("BufWritePre", {
	group = augroup("go_organize_imports", { clear = true }),
	pattern = "*.go",
	callback = function(event)
		local clients = vim.lsp.get_clients({ bufnr = event.buf, name = "gopls" })
		if vim.tbl_isempty(clients) then
			return
		end

		local client = clients[1]
		local params = vim.lsp.util.make_range_params(0, client.offset_encoding)
		params.context = { only = { "source.organizeImports" }, diagnostics = {} }

		local result = vim.lsp.buf_request_sync(event.buf, "textDocument/codeAction", params, 1000)
		for client_id, response in pairs(result or {}) do
			for _, action in ipairs(response.result or {}) do
				if action.edit then
					local action_client = vim.lsp.get_client_by_id(client_id)
					vim.lsp.util.apply_workspace_edit(action.edit, action_client and action_client.offset_encoding or "utf-16")
				end
			end
		end
	end,
})

-- Markdown settings (for Obsidian)
autocmd("FileType", {
	group = augroup("markdown_settings", { clear = true }),
	pattern = "markdown",
	callback = function()
		vim.opt_local.conceallevel = 2
	end,
})

-- Force treesitter highlighting on buffer enter
autocmd({ "BufEnter", "BufWinEnter" }, {
	group = augroup("treesitter_highlight", { clear = true }),
	callback = function(event)
		local buf = event.buf
		if vim.bo[buf].buftype == "" and vim.bo[buf].filetype ~= "" then
			pcall(vim.treesitter.start, buf)
		end
	end,
})
