return {
    "stevearc/aerial.nvim",
    dependencies = {
        "nvim-treesitter/nvim-treesitter",
    },
    keys = {
        { "<leader>o", "<cmd>AerialToggle!<CR>", desc = "Toggle code [O]utline" },
        { "[a", "<cmd>AerialPrev<CR>", desc = "Aerial prev symbol" },
        { "]a", "<cmd>AerialNext<CR>", desc = "Aerial next symbol" },
    },
    opts = {
        backends = { "lsp", "treesitter", "markdown", "man" },
        layout = {
            max_width = { 40, 0.2 },
            min_width = 20,
            win_opts = {},
            default_direction = "prefer_right",
        },
        show_guides = true,
        filter_kind = {
            "Class",
            "Constructor",
            "Enum",
            "Function",
            "Interface",
            "Module",
            "Method",
            "Struct",
        },
        -- Attach aerial to fzf-lua for symbol search
        attach_mode = "window",
    },
}
