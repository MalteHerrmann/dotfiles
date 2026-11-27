-- require configuration
require("config.lazy")

-- Find the nearest local TypeScript install and its major version.
local function ts_install(bufnr)
	local file = vim.api.nvim_buf_get_name(bufnr)
	for dir in vim.fs.parents(file) do
		local pkg = dir .. "/node_modules/typescript/package.json"
		if vim.uv.fs_stat(pkg) then
			local ok, json = pcall(vim.json.decode, table.concat(vim.fn.readfile(pkg), "\n"))
			return dir, ok and tonumber((json.version or ""):match("^(%d+)")) or nil
		end
	end
end

-- TS < 7: use ts_ls with the local tsserver.
vim.lsp.config("ts_ls", {
	root_dir = function(bufnr, on_dir)
		local dir, major = ts_install(bufnr)
		if dir and major and major < 7 then
			on_dir(dir)
		end
	end,
})

-- TS >= 7 or no local install: use the native TS 7 server.
vim.lsp.config("tsgo", {
	cmd = function(dispatchers, config)
		local cmd = "tsc"
		local local_cmd = config.root_dir and (config.root_dir .. "/node_modules/.bin/tsc")
		if local_cmd and vim.fn.executable(local_cmd) == 1 then
			cmd = local_cmd
		end
		return vim.lsp.rpc.start({ cmd, "--lsp", "--stdio" }, dispatchers)
	end,
	root_dir = function(bufnr, on_dir)
		local dir, major = ts_install(bufnr)
		if not dir or not major or major >= 7 then
			on_dir(dir or vim.fn.getcwd())
		end
	end,
})

-- enable native LSP
vim.lsp.enable({
	"buf",
	"gopls",
	"rust-analyzer",
	-- "solidity_language_server",
	"solidity_ls_nomicfoundation",
	"ts_ls",
	"tsgo",
})
