return {
    "stevearc/conform.nvim",
    event = { "BufWritePre" },
    cmd = { "ConformInfo" },
    keys = {
        {
            "<leader>mp",
            function()
                require("conform").format({ async = true, lsp_format = "fallback" })
            end,
            mode = { "n", "v" },
            desc = "[M]ake [P]retty (format)",
        },
    },
    opts = {
        formatters_by_ft = {
            c = { "clang-format" },
            cpp = { "clang-format" },
            lua = { "stylua" },
            javascript = { "prettier" },
            javascriptreact = { "prettier" },
            typescript = { "prettier" },
            typescriptreact = { "prettier" },
            css = { "prettier" },
            json = { "prettier" },
            sql = { "sql_formatter" },
        },
        formatters = {
            sql_formatter = {
                prepend_args = { "-c", '{"language":"postgresql","tabWidth":4,"keywordCase":"upper"}' },
            },
        },
        format_on_save = {
            timeout_ms = 2000, -- prettier starts node, 500 is too tight
            lsp_format = "fallback",
        },
    },
}
