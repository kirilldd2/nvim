local cmp = require("cmp")

cmp.setup {
    sources = {
        {name = "nvim_lsp"},
        {name = "path"},
        {name = "buffer"},
    },
    mapping = {
        ["<C-j>"] = cmp.mapping.select_next_item {behavior = cmp.SelectBehavior.Insert},
        ["<C-k>"] = cmp.mapping.select_prev_item {behavior = cmp.SelectBehavior.Insert},
        ["<CR>"] = cmp.mapping(
            cmp.mapping.confirm {select = true, behavior = cmp.ConfirmBehavior.Insert},
            {"i", "c"}
        ),
    },
}

cmp.setup.filetype({"sql"}, {
    sources = {
        {name = "vim-dadbod-completion"},
        -- {name = "cmp-dbee"},
        {name = "buffer"},
    },
})
