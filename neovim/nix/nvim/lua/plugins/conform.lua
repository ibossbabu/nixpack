return {
  "conform.nvim",
  ft = { "nix", "c", "rust", "haskell" },
  after = function()
    require("conform").setup({
      formatters_by_ft = {
        nix = { "alejandra" },
        c = { "clang-format", lsp_format = "fallback" },
        rust = { "rustfmt", lsp_format = "fallback" },
        haskell = { "ormolu" },
      },

      formatters = {
        alejandra = {
          args = { "--quiet" },
        },
        ["clang-format"] = {
          prepend_args = { "--style={IndentWidth: 4}" },
        },
        rustfmt = {
          args = { '--edition', '2024' },
        },
        ormolu = {
          args = { "--color", "never", "--stdin-input-file", "$FILENAME" },
        },
      },

      format_on_save = {
        timeout_ms = 500,
        lsp_format = "fallback",
      },
    })
  end,
}
