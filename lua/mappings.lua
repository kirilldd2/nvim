require "nvchad.mappings"

local map = vim.keymap.set
local nomap = vim.keymap.del

-- goodz
-- up/down
map('n', '<C-d>', '<C-d>zz', { noremap = true })
map('n', '<C-u>', '<C-u>zz', { noremap = true })
-- search
map('n', 'n', 'nzzzv', { noremap = true })
map('n', 'N', 'Nzzzv', { noremap = true })
-- indents
map('v', '>', '>gv', { noremap = true })
map('v', '<', '<gv', { noremap = true })
-- don't copy replaced text
map('x', 'p', 'p:let @+=@0<CR>:let @"=@0<CR>', { noremap = true })

-- tmux
map('n', '<C-h>', '<cmd> TmuxNavigateLeft<CR>', { desc = 'tmux window left' })
map('n', '<C-l>', '<cmd> TmuxNavigateRight<CR>', { desc = 'tmux window right' })
map('n', '<C-j>', '<cmd> TmuxNavigateDown<CR>', { desc = 'tmux window down' })
map('n', '<C-k>', '<cmd> TmuxNavigateUp<CR>', { desc = 'tmux window up' })

-- todo
map(
    'n', ']t',
    function()
        require("todo-comments").jump_next()
    end,
    { desc = 'TODO Next item' }
)
map(
    'n', '[t',
    function()
        require("todo-comments").jump_prev()
    end,
    { desc = 'TODO Previous item' }
)

-- telescope
map(
    'n', '<leader>fgp',
    function()
        require("telescope.builtin").live_grep({
            cwd = "~/go/",
            prompt = "Go Packages",
            type_filter = "go",
        })
    end,
    { desc = 'telescope Search go packages' }
)
map(
    'n', '<leader>fgs',
    function()
        require("telescope.builtin").live_grep({
            cwd = "/usr/local/go/src/",
            prompt = "Go Sources",
            type_filter = "go",
        })
    end,
    { desc = 'telescope Search go sources' }
)
map(
    'n', '<leader>fgf',
    function()
        require("telescope.builtin").find_files({
            cwd = "~/go/",
            prompt = "Go package files"
        })
    end,
    { desc = 'telescope Find Go files' }
)

-- defaults override
nomap('n', '<leader>rn')
nomap('n', '<leader>n')
map(
    'n', '<leader>rn',
    function()
        require "nvchad.lsp.renamer" ()
    end,
    { desc = 'LSP rename' }
)

-- TODO: fix lazygit in vertical term
map(
    { "n", "t" }, "<A-v>",
    function()
        require("nvchad.term").toggle { pos = "vsp", id = "vtoggleTerm", size = 0.5 }
    end,
    { desc = "terminal toggleable vertical term with" }
)

-- disabled
nomap('n', '<leader>h')
nomap('n', '<leader>v')

-- persistence
map(
    'n', '<leader>rs',
    function()
        require("persistence").load()
    end,
    { desc = 'persistence Restore session for the current directory' }
)
map(
    'n', '<leader>rx',
    function()
        require("persistence").stop()
    end,
    { desc = "persistence Stop => session won't be saved on exit" }
)

-- illuminate
map(
    'n', ']i',
    function()
        require('illuminate').goto_next_reference(false)
    end,
    { desc = 'illuminate Goto next illuminated word' }
)
map(
    'n', '[i',
    function()
        require('illuminate').goto_prev_reference(false)
    end,
    { desc = 'illuminate Goto prev illuminated word' }
)

-- tabufline
map(
    'n', '<leader>X',
    function()
        require("nvchad.tabufline").closeBufs_at_direction('left')
        require("nvchad.tabufline").closeBufs_at_direction('right')
    end,
    { desc = 'tabufline Close all other tabs' }
)

-- harpoon
map(
    'n', '<leader>ha',
    function()
        require("harpoon.mark").add_file()
    end,
    { desc = 'harpoon Add file to Harpoon' }
)
map(
    'n', '<leader>hm',
    function()
        require("harpoon.ui").toggle_quick_menu()
    end,
    { desc = 'harpoon Toggle Harpoon menu' }
)
map(
    'n', '<leader>h1',
    function()
        require("harpoon.ui").nav_file(1)
    end,
    { desc = 'harpoon Go to Harpoon 1st file' }
)
map(
    'n', '<leader>h2',
    function()
        require("harpoon.ui").nav_file(2)
    end,
    { desc = 'harpoon Go to Harpoon 2st file' }
)
map(
    'n', '<leader>h3',
    function()
        require("harpoon.ui").nav_file(3)
    end,
    { desc = 'harpoon Go to Harpoon 3st file' }
)
map(
    'n', '<leader>h4',
    function()
        require("harpoon.ui").nav_file(4)
    end,
    { desc = 'harpoon Go to Harpoon 4st file' }
)

-- trouble
map(
    'n', '<leader>tt',
    function()
        require("trouble").toggle()
    end,
    { desc = 'trouble Toggle window' }
)

-- dap
map('n', '<leader>db', '<cmd> DapToggleBreakpoint <CR>', { desc = 'DAP Add breakpoint at line' })
map('n', '<leader>ds', '<cmd> DapStepOver <CR>', { desc = 'DAP Debugger step' })
map('n', '<leader>di', '<cmd> DapStepInto <CR>', { desc = 'DAP Debugger step into' })
map('n', '<leader>du', '<cmd> DapStepOut <CR>', { desc = 'DAP Debugger step out' })
map('n', '<leader>dc', '<cmd> DapContinue <CR>', { desc = 'DAP Debugger start/go to BP' })
map('n', '<leader>dt', '<cmd> DapTerminate <CR>', { desc = 'DAP Debugger terminate' })
map(
    'n', '<leader>dov',
    function()
        local widgets = require('dap.ui.widgets');
        local sidebar = widgets.sidebar(widgets.scopes);
        sidebar.toggle();
    end,
    { desc = 'DAP Open variables' }
)
map(
    'n', '<leader>dos',
    function()
        local widgets = require('dap.ui.widgets');
        local sidebar = widgets.sidebar(widgets.frames);
        sidebar.toggle();
    end,
    { desc = 'DAP Open call frames' }
)

-- dap-go
map(
    'n', '<leader>dgt',
    function()
        require('dap-go').debug_test()
    end,
    { desc = 'DAP Debug go test' }
)
map(
    'n', '<leader>dgl',
    function()
        require('dap-go').debug_last()
    end,
    { desc = 'DAP Debug last go test' }
)

-- gitsigns
map(
    'n', ']c',
    function()
        if vim.wo.diff then
            return "]c"
        end
        vim.schedule(function()
            require("gitsigns").next_hunk()
        end)
        return "<Ignore>"
    end,
    { desc = 'gitsigns Goto next hunk' }
)
map(
    'n', '[c',
    function()
        if vim.wo.diff then
            return "[c"
        end
        vim.schedule(function()
            require("gitsigns").prev_hunk()
        end)
        return "<Ignore>"
    end,
    { desc = 'gitsigns Goto prev hunk' }
)
