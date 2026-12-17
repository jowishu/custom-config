require("core.options") -- Load general options
require("core.keymaps") -- Load general keymaps
require("core.snippets") -- Custom code snippets
require("core.colortheme")
require("core.autocmd")

vim.pack.add({ "https://github.com/zuqini/zpack.nvim" })
require("zpack").setup({
  require("plugins.neo-tree"),
  require("plugins.lualine"),
  require("plugins.treesitter"),
  require("plugins.telescope"),
  require("plugins.lsp"),
  require("plugins.luasnip"),
  require("plugins.autocmp"),
  require("plugins.gitsigns"),
  require("plugins.indent-blankline"),
  require("plugins.misc"),
  require("plugins.md-render"),
  require("plugins.formatting"),
  -- require("plugins.svnj"),
  require("plugins.codecompanion"),
})

vim.lsp.log.set_level("ERROR")

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et
