return {
  "j-hui/fidget.nvim",
  event = "LspAttach",
  opts = {
    progress = {
      display = {
        done_icon = "✓",
      },
    },
    notification = {
      -- Keep nvim-notify as the primary notifier; fidget only handles LSP progress.
      override_vim_notify = false,
    },
  },
}
