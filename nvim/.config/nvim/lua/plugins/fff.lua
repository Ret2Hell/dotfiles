-- <Leader>ff replaces the AstroNvim picker; <Leader>fF and <Leader>/ keep their defaults.
---@type LazySpec
return {
  "dmtrKovalenko/fff.nvim",
  build = function() require("fff.download").download_or_build_binary() end,
  lazy = false,
  dependencies = {
    "AstroNvim/astrocore",
    opts = {
      mappings = {
        n = {
          ["<Leader><Space>"] = { function() require("fff").find_files() end, desc = "Find files (FFF)" },
          ["<Leader>ff"] = { function() require("fff").find_files() end, desc = "Find files (FFF)" },
          ["<Leader>s"] = { desc = "Search (FFF)" },
          ["<Leader>sg"] = { function() require("fff").live_grep() end, desc = "Grep (FFF)" },
          ["<Leader>sw"] = {
            function() require("fff").live_grep { query = vim.fn.expand "<cword>" } end,
            desc = "Word under cursor (FFF)",
          },
        },
      },
    },
  },
  opts = {
    lazy_sync = true,
    prompt_vim_mode = true,
    layout = { prompt_position = "top", preview_position = "right" },
    preview = { line_numbers = true },
  },
}
