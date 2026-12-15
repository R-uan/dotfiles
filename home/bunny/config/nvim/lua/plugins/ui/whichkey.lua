return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    preset = "helix",
    plugins = {
      presets = {
        g = true, -- bindings for folds, spelling and others prefixed with z
        z = true, -- bindings for prefixed with g
      },
    },
    -- Labelled prefix groups for the cheatsheet. The leader popup prints
    -- these titles instead of a bare key, which makes the menu scannable.
    spec = {
      { "<leader>f", group = "find / format" },
      { "<leader>g", group = "git / goto" },
      { "<leader>h", group = "hunk" },
      { "<leader>s", group = "search / symbol" },
      { "<leader>c", group = "code" },
      { "<leader>n", group = "navigate" },
      { "<leader>x", group = "trouble" },
      { "<leader>C", group = "cmake" },
      { "<leader>t", group = "terminal" },
      { "<leader>b", group = "buffer" },
    },
  },
  keys = {
    {
      "<leader>?",
      function()
        require "which-key".show { global = false }
      end,
      desc = "Buffer keymaps",
    },
    {
      "<leader>K",
      function()
        require "which-key".show { global = true }
      end,
      desc = "All keymaps (cheatsheet)",
    },
  },
}
