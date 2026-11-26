return {
  "akinsho/toggleterm.nvim",
  version = "*",
  cmd = { "ToggleTerm", "TermExec" },
  opts = {
    open_mapping = [[<C-\>]],
    direction = "float",
    float_opts = {
      border = "rounded",
    },
    shade_terminals = false,
    insert_mappings = true,
    terminal_mappings = true,
    start_in_insert = true,
    persist_size = true,
  },
  keys = {
    { [[<C-\>]],      "<cmd>ToggleTerm<cr>",                   desc = "Toggle terminal" },
    { "<leader>th",   "<cmd>ToggleTerm direction=horizontal<cr>", desc = "Terminal (horizontal)" },
    { "<leader>tv",   "<cmd>ToggleTerm direction=vertical size=80<cr>", desc = "Terminal (vertical)" },
    { "<leader>tf",   "<cmd>ToggleTerm direction=float<cr>",   desc = "Terminal (float)" },
  },
}
