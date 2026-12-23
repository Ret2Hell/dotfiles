-- Use fff behind the AstroNvim keys for finding files and text.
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
          ["<Leader><Space>"] = { function() require("fff").find_files() end, desc = "Find files" },
          ["<Leader>ff"] = { function() require("fff").find_files() end, desc = "Find files" },
          ["<Leader>fw"] = { function() require("fff").live_grep() end, desc = "Find words" },
          ["<Leader>fc"] = {
            function() require("fff").live_grep { query = vim.fn.expand "<cword>" } end,
            desc = "Find word under cursor",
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
