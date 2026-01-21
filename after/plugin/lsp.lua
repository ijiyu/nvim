
require('mini.snippets').setup({})
require('mini.completion').setup({})

---
-- Language server configuration
---
vim.o.pumheight = 5
vim.o.pumblend = 10

-- These keymaps are the defaults in Neovim v0.10
if vim.fn.has('nvim-0.11') == 0 then
  -- NOTE: vim.diagnostic.goto_* methods are deprecated in v0.11
  -- that's why we put these under a conditional block
  vim.keymap.set('n', '[d', '<cmd>lua vim.diagnostic.goto_prev()<cr>')
  vim.keymap.set('n', ']d', '<cmd>lua vim.diagnostic.goto_next()<cr>')
  vim.keymap.set('n', '<C-w>d', '<cmd>lua vim.diagnostic.open_float()<cr>')
  vim.keymap.set('n', '<C-w><C-d>', '<cmd>lua vim.diagnostic.open_float()<cr>')
end

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(event)
    local bufmap = function(mode, rhs, lhs)
      vim.keymap.set(mode, rhs, lhs, {buffer = event.buf})
    end

    -- These keymaps are the defaults in Neovim v0.11
    bufmap('n', 'K', '<cmd>lua vim.lsp.buf.hover()<cr>')
    bufmap('n', 'grr', '<cmd>lua vim.lsp.buf.references()<cr>')
    bufmap('n', 'gri', '<cmd>lua vim.lsp.buf.implementation()<cr>')
    bufmap('n', 'grn', '<cmd>lua vim.lsp.buf.rename()<cr>')
    bufmap('n', 'gra', '<cmd>lua vim.lsp.buf.code_action()<cr>')
    bufmap('n', 'gO', '<cmd>lua vim.lsp.buf.document_symbol()<cr>')
    bufmap({'i', 's'}, '<C-s>', '<cmd>lua vim.lsp.buf.signature_help()<cr>')
  end,
})

-- This function will use the "legacy setup" on older Neovim version.
-- The new api is only available on Neovim v0.11 or greater.
local function lsp_setup(server, opts)
  if vim.fn.has('nvim-0.11') == 0 then
    require('lsp-zero')[server].setup(opts)
    return
  end

  if not vim.tbl_isempty(opts) then
    vim.lsp.config(server, opts)
  end

  vim.lsp.enable(server)
end
lsp_setup('clangd', {
  cmd = { "clangd", "--query-driver=/opt/homebrew/bin/g++-15" },
})

-- Java LSP (jdtls) setup
vim.api.nvim_create_autocmd("FileType", {
  pattern = "java",
  callback = function()
    local jdtls = require("jdtls")

    -- Find project root
    local root = require("jdtls.setup").find_root({
      ".git",
      "mvnw",
      "gradlew",
      "pom.xml",
      "build.gradle",
    })

    if root == nil then
      print("jdtls error: no root directory found")
      return
    end

    local config = {
      cmd = { "/opt/homebrew/bin/jdtls" },
      root_dir = root,
      settings = { java = {} },
    }

    jdtls.start_or_attach(config)
  end,
})
-- Haskell LSP
lsp_setup('hls', {
  cmd = { vim.fn.expand("~/.ghcup/bin/haskell-language-server-wrapper"), "--lsp" },
  filetypes = { "haskell", "lhaskell" },
  root_dir = vim.fs.root(0, { "hie.yaml", "stack.yaml", "cabal.project", "package.yaml" }),
  settings = {
    haskell = {
      formattingProvider = "ormolu", -- or "fourmolu", "stylish-haskell"
      checkProject = true,
    },
  },
})
