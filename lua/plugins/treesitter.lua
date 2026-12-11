--require'nvim-treesitter.configs'.setup ({
    --ensure_installed = {
        --'cpp',
    --},
--})

require("nvim-treesitter").setup({
  -- Directorio donde se guardan los parsers (opcional, este es el default)
  install_dir = vim.fn.stdpath("data") .. "/site",
})

-- Instalar los parsers esenciales automáticamente
require("nvim-treesitter").install({
  "lua",
  "vim",
  "vimdoc",
  "query",
  "markdown",
  "markdown_inline",
})

-- Activar resaltado de sintaxis nativo de Neovim en los buffers
vim.api.nvim_create_autocmd("FileType", {
  callback = function()
    pcall(vim.treesitter.start)
  end,
})
