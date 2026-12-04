local keymap = vim.keymap.set

vim.g.mapleader = " "

keymap("n", "<leader>pv", function()
	local dir = vim.fn.expand("%:p:h")
	vim.cmd.edit(dir ~= "" and dir or ".")
end)

keymap("n", "<leader>h", ":noh<CR>")

keymap("v", "J", ":m '>+1<CR>gv=gv")
keymap("v", "K", ":m '<-2<CR>gv=gv")

keymap("n", "<leader>u", vim.cmd.Undotree)

keymap("x", "<leader>p", '"_dP')

keymap({ "n", "x" }, "<leader>wt", ":set wrap!<CR>")
