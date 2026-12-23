---@type LazySpec
return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    filesystem = {
      -- Show the tree as a sidebar for `nvim .` instead of filling the window.
      hijack_netrw_behavior = "open_default",
    },
  },
}
