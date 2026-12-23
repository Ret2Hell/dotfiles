local mise_data = vim.env.MISE_DATA_DIR or ((vim.env.XDG_DATA_HOME or vim.fn.expand "~/.local/share") .. "/mise")
local oxlint_configs = { ".oxlintrc.json", ".oxlintrc.jsonc", "oxlint.config.ts" }
-- Installed by the community packs, but not used here.
local unused_tools = { "vtsls", "selene", "debugpy", "delve", "js-debug-adapter", "bash-debug-adapter", "emmet-ls" }

---@type LazySpec
return {
  {
    "AstroNvim/astrolsp",
    ---@type AstroLSPOpts
    opts = {
      servers = { "tsrs" },
      -- tsrs replaces the server from the typescript pack
      handlers = { vtsls = false },
      config = {
        tsrs = {
          -- The shim resolves tsrs without requiring an activated shell PATH.
          cmd = { mise_data .. "/shims/tsrs", "--lsp", "-stdio" },
          filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
          root_markers = { "tsconfig.json", "jsconfig.json", "package.json", ".git" },
          settings = {
            typescript = {
              inlayHints = {
                enumMemberValues = { enabled = true },
                functionLikeReturnTypes = { enabled = true },
                parameterNames = { enabled = "literals" },
                parameterTypes = { enabled = true },
                propertyDeclarationTypes = { enabled = true },
                variableTypes = { enabled = false },
              },
            },
          },
        },
        oxlint = {
          -- Only run in projects with an oxlint config, preferring one at the repo root (monorepos).
          root_dir = function(bufnr, on_dir)
            local git = vim.fs.root(bufnr, ".git")
            local root = git and vim.fs.root(git, oxlint_configs) or vim.fs.root(bufnr, oxlint_configs)
            if root then on_dir(root) end
          end,
          settings = { fixKind = "all" },
        },
      },
    },
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    opts = function(_, opts)
      opts.ensure_installed = vim.tbl_filter(
        function(tool) return not vim.tbl_contains(unused_tools, tool) end,
        opts.ensure_installed or {}
      )
      vim.list_extend(opts.ensure_installed, { "oxfmt", "golangci-lint" })
    end,
  },
  {
    -- golangci-lint already reports through its language server; avoid duplicates.
    "jay-babu/mason-null-ls.nvim",
    opts = { handlers = { golangci_lint = function() end } },
  },
}
