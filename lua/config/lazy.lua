local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = " "

local plugins = {
    -- general
    { 'Pocco81/auto-save.nvim' },
    { 'windwp/nvim-autopairs' },
    {
        'nvimdev/dashboard-nvim',
        event = 'VimEnter',
    },

    -- apariencia
    {
	dir = vim.fn.stdpath("config") .. "/deltafruit.dnvim",
	name = "deltafruit",
	lazy = false,
	priority = 1000,
	config = function()
		vim.cmd.colorscheme("deltafruit")
	end,
    },
    { 'wuelnerdotexe/vim-enfocado'},
    { 'tiagovla/tokyodark.nvim'},
    { 'sontungexpt/sttusline'},

    -- plugins
    { 'akinsho/toggleterm.nvim' },
    { 'nvim-tree/nvim-tree.lua',
        dependencies = { {'nvim-tree/nvim-web-devicons'} }
    },
    {
        'nvim-treesitter/nvim-treesitter',
        branch = 'main',
        build = ':TSUpdate',
    },
    {
        'petertriho/nvim-scrollbar',
        branch = 'v1',
    },
    { 'lewis6991/gitsigns.nvim'},
    { 'dgagn/diagflow.nvim' },
    { 'lewis6991/satellite.nvim'},
    { 'folke/trouble.nvim' },
    -- { 'jose-elias-alvarez/null-ls.nvim',
    { 'nvimtools/none-ls.nvim',
        dependencies = { 'nvim-lua/plenary.nvim' }
    },
    { 'github/copilot.vim' },
    {
        'toppair/peek.nvim',
        event = { 'VeryLazy' },
        build = 'deno task --quiet build:fast',
        config = function()
            require('peek').setup()
            vim.api.nvim_create_user_command('PeekOpen', require('peek').open, {})
            vim.api.nvim_create_user_command('PeekClose', require('peek').close, {})
        end,
    },
    {
        "CopilotC-Nvim/CopilotChat.nvim",
        dependencies = {
            { "nvim-lua/plenary.nvim", branch = "master" },
        },
        build = "make tiktoken",
        opts = {

            model = '', -- auto, gpt-5-mini, etc
            temperature = 0.1, -- Lower = focused, higher = creative
            trusted_tools = {
                "file",
                "glob",
                "grep",
                --"bash",
                --"edit",
            },

            window = {
                layout = 'vertical', -- float, vertical, horizontal
                position = 'right',
                width = 0.35, -- Fixed width in columns
                --height = 20, -- Fixed height in rows
                border = 'rounded', -- 'single', 'double', 'rounded', 'solid'
                title = 'Copilot Chat',
                zindex = 100, -- Ensure window stays on top
            },

            headers = {
                user = 'You',
                assistant = 'Copilot',
                tool = '🔧 Tool',
            },

            separator = '━━',
            auto_fold = false, -- Automatically folds non-assistant messages

            mappings = {
                reset = false,
            },

            prompts = {
                MyCustomPrompt = {
                    prompt = 'Explain how it works.',
                    system_prompt = 'You are very good at explaining stuff',
                    mapping = '<leader>ccmc',
                    description = 'My custom prompt description',
                },
                Yarrr = {
                    system_prompt = 'You are fascinated by pirates, so please respond in pirate speak.',
                },
                NiceInstructions = {
                    system_prompt = 'You are a nice coding tutor, so please respond in a friendly and helpful manner.',
                }
            },
            -- See Configuration section for options
        },
    },

    -- lg/lsp
    { 'neovim/nvim-lspconfig' },
    { 'williamboman/mason.nvim' },
    { 'williamboman/mason-lspconfig.nvim' },

    { 'VonHeikemen/lsp-zero.nvim',
        branch = 'v1.x',
        dependencies = {
            -- Autocompletion
            {'hrsh7th/nvim-cmp'},         -- Required
            {'hrsh7th/cmp-nvim-lsp'},     -- Required
            {'hrsh7th/cmp-buffer'},       -- Optional
            {'hrsh7th/cmp-path'},         -- Optional
            {'saadparwaiz1/cmp_luasnip'}, -- Optional
            -- Snippets
            {'L3MON4D3/LuaSnip'},
            {'rafamadriz/friendly-snippets'}, -- Optional
        }
    },
    { 'nvimdev/lspsaga.nvim' }
}

require("lazy").setup(plugins, {})
