local plugins = {
    -- TODO: think about "stevearc/conform.nvim"
    -- TODO: fix lazy loading --- https://lazy.folke.io/spec/lazy_loading
    {
        "williamboman/mason.nvim",
        opts = {
            ensure_installed = {
                "gopls",
                "goimports-reviser",
                "clangd",
                "stylua",
                "typescript-language-server",
            },
        },
    },
    {
        "neovim/nvim-lspconfig",
        config = function()
            require "configs.lspconfig"
        end,
    },
    {
        "christoomey/vim-tmux-navigator",
        lazy = false,
    },
    {
        "nvim-treesitter/nvim-treesitter",
        opts = {
            ensure_installed = {
                "vim",
                "lua",
                "go",
                "gomod",
                "gosum",
                "gitignore",
            },
        },
    },
    {
        "nvimtools/none-ls.nvim",
        ft = { "go", "c" },
        event = "VeryLazy",
        opts = function()
            return require "configs.null-ls"
        end
    },
    {
        "nvim-lua/plenary.nvim",
    },
    {
        "folke/todo-comments.nvim",
        lazy = false,
        dependencies = { "nvim-lua/plenary.nvim" },
        opts = {

        },
    },
    {
        "folke/persistence.nvim",
        event = "BufReadPre", -- this will only start session saving when an actual file was opened
        opts = {},
    },
    {
        "RRethy/vim-illuminate",
        lazy = false,
    },
    {
        "ThePrimeagen/harpoon",
        lazy = false,
    },
    {
        "folke/trouble.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
    },
    {
        "mfussenegger/nvim-dap",
    },
    {
        "leoluz/nvim-dap-go",
        ft = "go",
        dependencies = "mfussenegger/nvim-dap",
        config = function(_, opts)
            require("dap-go").setup(opts)
        end
    },
    {
        "olexsmir/gopher.nvim",
        ft = "go",
        config = function(_, opts)
            require("gopher").setup(opts)
        end,
        build = function()
            vim.cmd [[silent! GoInstallDeps]]
        end
    },
    {
        'Exafunction/codeium.vim',
        event = 'BufEnter',
    },
    {
        "kndndrj/nvim-dbee",
        dependencies = {
            "MunifTanjim/nui.nvim",
        },
        build = function()
            require("dbee").install()
        end,
        config = function()
            require("dbee").setup({
                result = {
                    page_size = 500,
                },
            })
        end,
        lazy = false,
    },
    -- TODO: figure out cmp integration with nvchad
    {
        "hrsh7th/nvim-cmp",
        dependencies = {
            {
                "MattiasMTS/cmp-dbee",
                dependencies = {
                    { "kndndrj/nvim-dbee" }
                },
                ft = "sql", -- optional but good to have
                opts = {},  -- needed
                lazy = false,
            },
        },
        opts = {
            sources = {
                { "cmp-dbee" },
            },
        },
        config = function()
            require "configs.cmp"
        end
    },
    {
        'kristijanhusak/vim-dadbod-ui',
        dependencies = {
            { 'tpope/vim-dadbod',                     lazy = true },
            { 'kristijanhusak/vim-dadbod-completion', ft = { 'sql', 'mysql', 'plsql' }, lazy = false },
        },
        cmd = {
            'DBUI',
            'DBUIToggle',
            'DBUIAddConnection',
            'DBUIFindBuffer',
        },
        init = function()
            -- Your DBUI configuration
            vim.g.db_ui_use_nerd_fonts = 1
        end,
    },
    -- override telescope from here -- https://github.com/NvChad/NvChad/blob/v2.5/lua/nvchad/plugins/init.lua
    {
        "nvim-telescope/telescope.nvim",
        dependencies = { "nvim-treesitter/nvim-treesitter" },
        cmd = "Telescope",
        opts = function()
            return require "nvchad.configs.telescope"
        end,
        config = function(_, opts)
            local telescope = require "telescope"

            -- defaults: https://github.com/nvim-telescope/telescope.nvim/blob/master/doc/telescope.txt
            opts['defaults']['vimgrep_arguments'] = {
                "rg",
                "--color=never",
                "--no-heading",
                "--with-filename",
                "--line-number",
                "--column",
                "--smart-case",
                -- XXX: search dotfiles and ignore .git dir
                "--hidden",
                "--glob=!.git/**",
                -- others
                "--follow",
            }

            telescope.setup(opts)

            -- load extensions
            for _, ext in ipairs(opts.extensions_list) do
                telescope.load_extension(ext)
            end
        end,
    },
}

return plugins
