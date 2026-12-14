return {
  "vimtex",
  before = function()
    vim.g.vimtex_view_method = "zathura"

    vim.g.vimtex_compiler_method = "latexmk"
    vim.g.vimtex_compiler_latexmk = {
      out_dir = "build",
      options = {
        "-pdf",
        "-file-line-error",
        "-synctex=1",
        "-interaction=nonstopmode",
      },
    }

    vim.g.vimtex_doc_enabled = 0
    vim.g.vimtex_complete_enabled = 0
    vim.g.vimtex_syntax_enabled = 0
    vim.g.vimtex_imaps_enabled = 1

    vim.g.vimtex_view_forward_search_on_start = 0

    vim.keymap.set("n", "<leader>ll", "<Plug>(vimtex-compile)", { desc = "VimTeX Compile" })
  end,
}
