vim.opt.autoindent = true

vim.cmd("filetype plugin indent on")

vim.opt.guicursor = ""

vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.smartindent = true

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.o.termguicolors = true

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")

vim.diagnostic.config({
  virtual_text = true,  -- show inline error/warning text
  signs = true,         -- show signs in gutter
  float = { border = "rounded" }, -- floating window style
  update_in_insert = false,
})
vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float)
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev)
vim.keymap.set("n", "]d", vim.diagnostic.goto_next)
vim.keymap.set("n", "<leader>d", "<cmd>Telescope diagnostics<CR>")

vim.api.nvim_create_user_command("CppTemplate", function()
  vim.api.nvim_buf_set_lines(0, 0, 0, false, {
    "#include <bits/stdc++.h>",
    "using namespace std;",
    "typedef long long ll;",
    "",
    "int main() {",
    "    ios::sync_with_stdio(false);",
    "    cin.tie(nullptr);",
    "}"
  })
end, {})

vim.keymap.set("n", "cpp", "<cmd>CppTemplate<CR>", { noremap = true, silent = true })

vim.keymap.set("n", "<leader>w", function()
  vim.cmd([[%s/\s\+$//e]])
end, { desc = "Delete trailing whitespace" })
