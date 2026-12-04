local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd
local keymap = vim.keymap.set

keymap("n", "<space>e", vim.diagnostic.open_float)
keymap("n", "<space>q", vim.diagnostic.setloclist)

autocmd("LspAttach", {
	group = augroup("dnv_lsp", {}),
	callback = function(ev)
		-- Buffer local mappings.
		-- See `:help vim.lsp.*` for documentation on any of the below functions
		local opts = { buffer = ev.buf }
		keymap("n", "gD", vim.lsp.buf.declaration, opts)
		keymap("n", "gd", vim.lsp.buf.definition, opts)
		keymap("n", "gi", vim.lsp.buf.implementation, opts)
		keymap("n", "<C-k>", vim.lsp.buf.signature_help, opts)
		keymap("n", "<space>wa", vim.lsp.buf.add_workspace_folder, opts)
		keymap("n", "<space>wr", vim.lsp.buf.remove_workspace_folder, opts)
		keymap("n", "<space>wl", function()
			print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
		end, opts)
		keymap("n", "<space>D", vim.lsp.buf.type_definition, opts)
		keymap("n", "<space>rn", vim.lsp.buf.rename, opts)
		keymap({ "n", "v" }, "<space>ca", vim.lsp.buf.code_action, opts)
		keymap("n", "gr", vim.lsp.buf.references, opts)
	end,
})

local enable_server = {
	"gdscript",
	"ruby_lsp",
}

local skip_server = {
	"rust_analyzer",
	"ts_ls",
}

local skip = {}

for _, value in ipairs(skip_server) do
	skip[value] = true
end

local ok, registry = pcall(require, "mason-registry")

local function enable(name)
	if name == nil then
		return
	end

	if not skip[name] then
		vim.lsp.enable(name)
	end
end

if ok then
	local package_to_lspconfig = {}

	for _, pkg in ipairs(registry.get_installed_packages()) do
		local lspconfig = vim.tbl_get(pkg.spec, "neovim", "lspconfig")
		if lspconfig then
			package_to_lspconfig[pkg.spec.name] = lspconfig
		end
	end

	for _, lspserver in pairs(package_to_lspconfig) do
		enable(lspserver)
	end
end

for _, lspserver in ipairs(enable_server) do
	enable(lspserver)
end
