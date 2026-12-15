return {
  {
    "p00f/clangd_extensions.nvim",
    ft = { "c", "cpp", "objc", "objcpp", "cuda" },
    opts = {
      inlay_hints = {
        inline = false,
      },
      ast = {
        role_icons = {
          type = "",
          declaration = "",
          expression = "",
          specifier = "",
          statement = "",
          ["template argument"] = "",
        },
        kind_icons = {
          Compound = "",
          Recovery = "",
          TranslationUnit = "",
          PackExpansion = "",
          TemplateTypeParm = "",
          TemplateTemplateParm = "",
          TemplateParamObject = "",
        },
      },
    },
    keys = {
      { "<leader>ch", "<cmd>ClangdSwitchSourceHeader<cr>", desc = "Switch source/header" },
      { "<leader>ci", "<cmd>ClangdSymbolInfo<cr>",        desc = "Symbol info" },
      { "<leader>ct", "<cmd>ClangdTypeHierarchy<cr>",     desc = "Type hierarchy" },
      { "<leader>cm", "<cmd>ClangdMemoryUsage<cr>",       desc = "Clangd memory usage" },
    },
  },
  {
    "Civitasv/cmake-tools.nvim",
    ft = { "c", "cpp", "cmake" },
    cmd = {
      "CMakeGenerate",
      "CMakeBuild",
      "CMakeRun",
      "CMakeDebug",
      "CMakeSelectBuildTarget",
      "CMakeSelectLaunchTarget",
      "CMakeSelectKit",
    },
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      cmake_command = "cmake",
      cmake_build_directory = "build/${variant:buildType}",
      cmake_soft_link_compile_commands = true, -- symlink compile_commands.json to project root for clangd
      cmake_compile_commands_from_lsp = false,
      cmake_regenerate_on_save = true,
      cmake_runner = {
        name = "terminal",
      },
    },
    keys = {
      { "<leader>Cg", "<cmd>CMakeGenerate<cr>",           desc = "CMake generate" },
      { "<leader>Cb", "<cmd>CMakeBuild<cr>",              desc = "CMake build" },
      { "<leader>Cr", "<cmd>CMakeRun<cr>",                desc = "CMake run" },
      { "<leader>Cd", "<cmd>CMakeDebug<cr>",              desc = "CMake debug" },
      { "<leader>Ct", "<cmd>CMakeSelectBuildTarget<cr>",  desc = "Select build target" },
      { "<leader>Cl", "<cmd>CMakeSelectLaunchTarget<cr>", desc = "Select launch target" },
      { "<leader>Ck", "<cmd>CMakeSelectKit<cr>",          desc = "Select kit" },
    },
  },
}
