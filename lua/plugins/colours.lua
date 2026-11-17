return {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {},

    config = function()
        require("tokyonight").setup({
            style = "night",
            terminal_colours = true,

            on_colors = function(colors)
                colors.bg = "#181818"
            end
        })

        vim.cmd[[colorscheme tokyonight]]
    end,
}
