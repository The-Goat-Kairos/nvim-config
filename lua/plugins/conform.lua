return {
    "stevearc/conform.nvim",
    opts = {},
    config = function()
        require("conform").setup({
            formatters_by_ft = {
                c = { "clang-format" },
                haskell = { "stylish_hask" },
                rust = { "rustfmt", lsp_format = "fallback" },
                -- haskell = { "my_fourmolu" },
                html = { "html_beautify" },
                lua = { "my_stylua", stop_after_first = true },
                javascript = { "my_prettierd", stop_after_first = true },
            },
            formatters = {
                stylish_hask = {
                    command = "stylish-haskell",
                    stin = true,
                    args = {
                        "$FILENAME",
                        "--config",
                        "/home/kairos/dev/env/.config/nvim/lua/resources/.stylish-haskell.yaml"
                    }
                },
                -- my_fourmolu = {
                --     command = "fourmolu",
                --     stdin = true,
                --     args = {
                --         "--stdin-input-file",
                --         "$FILENAME"
                --     },
                -- },
                my_stylua = {
                    command = "stylua",
                    args = {
                        "--config-path",
                        "/home/kairos/.config/nvim/lua/resources/stylua.toml",
                        "--stdin-filepath",
                        "$FILENAME",
                        "-",
                    },
                },
                my_prettierd = {
                    command = "prettierd",
                    args = { "$FILENAME" },
                    stdin = true,
                    env = {
                        PRETTIERD_DEFAULT_CONFIG = "/home/kairos/.config/nvim/lua/resources/.prettierrc",
                    },
                },
            },
        })
    end,
}
