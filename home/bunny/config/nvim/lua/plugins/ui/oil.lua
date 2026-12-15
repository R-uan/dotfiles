return {
  "stevearc/oil.nvim",
  lazy = false,
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    default_file_explorer = false, -- keep neo-tree as the sidebar; oil opens on demand
    view_options = {
      show_hidden = true,
    },
    keymaps = {
      ["q"] = "actions.close",
    },
  },
  keys = {
    { "-", "<cmd>Oil<cr>", desc = "Open parent dir (Oil)" },
    { "<leader>o", "<cmd>Oil --float<cr>", desc = "Oil (floating)" },
  },
}
