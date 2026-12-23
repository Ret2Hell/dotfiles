-- Mapped to an empty function because unmapping would let the global
-- `[b`/`]b` buffer keys act on the sidebar window.
local function nothing() end

---@type LazySpec
return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    -- Plain file tree: no File/Bufs/Git tabs, and no keys that switch between them.
    source_selector = { winbar = false },
    window = {
      mappings = {
        ["<"] = { nothing, desc = "Disabled" },
        [">"] = { nothing, desc = "Disabled" },
        ["[b"] = { nothing, desc = "Disabled" },
        ["]b"] = { nothing, desc = "Disabled" },
      },
    },
    filesystem = {
      -- Show the tree as a sidebar for `nvim .` instead of filling the window.
      hijack_netrw_behavior = "open_default",
    },
  },
}
