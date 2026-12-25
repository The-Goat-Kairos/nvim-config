return {
    "lervag/vimtex",
    lazy = false,
    init = function()
        vim.g.vimtex_view_method = "zathura"
        vim.g.vimtex_compiler_latexmk = {
            aux_dir = "imfiles",
            options = {
                '-verbose',
                '-file-line-error',
                '-synctex=0',
                '-interaction=nonstopmode',
            },
        }
    end
}
