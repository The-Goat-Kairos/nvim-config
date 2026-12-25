return {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
        { "mason-org/mason.nvim", opts = {} },
        "neovim/nvim-lspconfig",
        "hrsh7th/cmp-nvim-lsp",
        "hrsh7th/cmp-buffer",
        "hrsh7th/cmp-path",
        "hrsh7th/cmp-cmdline",
        "hrsh7th/nvim-cmp",
    },
    opts = {},


    config = function()
        local cmp_lsp = require("cmp_nvim_lsp")
        local capabilities = vim.tbl_deep_extend(
            "force",
            {},
            vim.lsp.protocol.make_client_capabilities(),
            cmp_lsp.default_capabilities())

        require("mason-lspconfig").setup({
            ensure_installed = {
                "lua_ls",
                "pylsp"
            },
            handlers = {
                function(server_name)
                    require("lspconfig")[server_name].setup {
                        capabilities = capabilities
                    }
                end,

                ["pylsp"] = function()
                    print("Hi")
                    require("lspconfig").pylsp.setup {
                        capabilities = capabilities,
                        settings = {
                            pylsp = {
                                plugins = {
                                    pycodestyle = { enabled = false },
                                    pydocstyle  = { enabled = false },
                                    flake8      = { enabled = false },
                                    pylint      = { enabled = false },
                                    mccabe      = { enabled = false },

                                    pyflakes    = { enabled = false },
                                    autopep8    = { enabled = false },
                                    yapf        = { enabled = false },
                                },
                            },
                        },
                    }
                end,

                ["hls"] = function()
                    local lspconfig = require("lspconfig")
                    lspconfig.hls.setup {
                        settings = {
                            haskell = {
                                plugin = {
                                    hlint = {
                                        globalOn = false
                                    }
                                }
                            }
                        }
                    }
                end,
            }
        })
    end,
}
