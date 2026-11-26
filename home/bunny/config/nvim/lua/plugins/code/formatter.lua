return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      python = { "yapf", "-i" },
      qml = { "qmlformat" },
      cpp = { "clang-format" },
      typescript = { "prettier" },
      javascript = { "prettier" },
      javascriptreact = { "prettier" },
      typescriptreact = { "prettier" },
      nix = { "alejandra" },
      rust = { "rustfmt", lsp_format = "fallback" },
      html = { "prettier" },
    },
    -- Auto-format on save only for filetypes we explicitly opted in to,
    -- so other languages still need <leader>fc.
    format_on_save = function(bufnr)
      local ft = vim.bo[bufnr].filetype
      if ft == "rust" or ft == "html" then
        return { timeout_ms = 1000, lsp_format = "fallback" }
      end
    end,
  },
  keys = {
    {
      "<leader>fc",
      function()
        require "conform".format { timeout_ms = 500, lsp_fallback = true }
      end,
      desc = "Format buffer",
    },
  },
}
