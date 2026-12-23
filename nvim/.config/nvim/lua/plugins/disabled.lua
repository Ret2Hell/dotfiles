-- Extras bundled with AstroNvim and the community packs that aren't used here.
local plugins = {
  -- debugging
  "mfussenegger/nvim-dap",
  "rcarriga/nvim-dap-ui",
  "rcarriga/cmp-dap",
  "leoluz/nvim-dap-go",
  "mfussenegger/nvim-dap-python",
  "jay-babu/mason-nvim-dap.nvim",
  -- helper for vtsls, which tsrs replaces
  "yioneko/nvim-vtsls",
}

---@type LazySpec
return vim.tbl_map(function(plugin) return { plugin, enabled = false } end, plugins)
