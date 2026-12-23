-- Python and shell use the pack defaults, which also apply lint fixes on save.
local formatters_by_ft = {}
for _, ft in ipairs { "javascript", "javascriptreact", "typescript", "typescriptreact", "json", "jsonc" } do
  formatters_by_ft[ft] = { "oxfmt" }
end

---@type LazySpec
return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = formatters_by_ft,
    -- Leave lsp_format unset so the per-filetype values above are respected.
    format_on_save = function(bufnr)
      if vim.F.if_nil(vim.b[bufnr].autoformat, vim.g.autoformat, true) then return {} end
    end,
  },
}
