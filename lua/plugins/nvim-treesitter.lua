local parsers = {
    "c", "cpp", "lua", "vim", "vimdoc", "query",
    "javascript", "typescript", "tsx", "css", "html", "json",
    "markdown", "markdown_inline", "python", "bash", "sql",
}

-- Treesitter indentation is experimental: only for web files, C keeps its own
local indent_ft = {
    javascript = true,
    javascriptreact = true,
    typescript = true,
    typescriptreact = true,
    css = true,
}

return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            require("nvim-treesitter").install(parsers)

            vim.api.nvim_create_autocmd("FileType", {
                group = vim.api.nvim_create_augroup("treesitter-start", { clear = true }),
                callback = function(event)
                    -- pcall: some filetypes have no parser
                    if pcall(vim.treesitter.start, event.buf) and indent_ft[event.match] then
                        vim.bo[event.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                    end
                end,
            })
        end,
    },
    {
        "nvim-treesitter/nvim-treesitter-textobjects",
        branch = "main",
        dependencies = { "nvim-treesitter/nvim-treesitter" },
        config = function()
            require("nvim-treesitter-textobjects").setup({
                select = {
                    lookahead = true,
                    selection_modes = {
                        ["@parameter.outer"] = "v",
                        ["@function.outer"] = "V",
                        ["@class.outer"] = "<c-v>",
                    },
                    include_surrounding_whitespace = true,
                },
            })

            local function select(keys, query, group, desc)
                vim.keymap.set({ "x", "o" }, keys, function()
                    require("nvim-treesitter-textobjects.select").select_textobject(query, group)
                end, { desc = desc })
            end
            select("af", "@function.outer", "textobjects", "Select outer function")
            select("if", "@function.inner", "textobjects", "Select inner function")
            select("ac", "@class.outer", "textobjects", "Select outer class")
            select("ic", "@class.inner", "textobjects", "Select inner part of a class region")
            select("ao", "@comment.outer", "textobjects", "Select comment")
            select("as", "@local.scope", "locals", "Select language scope")

            vim.keymap.set("n", "<leader>a", function()
                require("nvim-treesitter-textobjects.swap").swap_next("@parameter.inner")
            end, { desc = "Swap with next parameter" })
            vim.keymap.set("n", "<leader>A", function()
                require("nvim-treesitter-textobjects.swap").swap_previous("@parameter.inner")
            end, { desc = "Swap with previous parameter" })
        end,
    },
    {
        -- Closes and renames JSX/HTML tags
        "windwp/nvim-ts-autotag",
        event = { "BufReadPre", "BufNewFile" },
        opts = {},
    },
}
