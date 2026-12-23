---@type LazySpec
return {
  "AstroNvim/astrocommunity",
  { import = "astrocommunity.pack.lua" },
  { import = "astrocommunity.pack.bash" },
  { import = "astrocommunity.pack.docker" },
  { import = "astrocommunity.pack.go" },
  { import = "astrocommunity.pack.golangci-lint" },
  { import = "astrocommunity.pack.json" },
  { import = "astrocommunity.pack.tailwindcss" },
  { import = "astrocommunity.pack.toml" },
  { import = "astrocommunity.pack.typescript" },
  { import = "astrocommunity.pack.oxlint" },
  -- The full python pack uses basedpyright, black and isort; pick ty and ruff instead.
  { import = "astrocommunity.pack.python.base" },
  { import = "astrocommunity.pack.python.ty" },
  { import = "astrocommunity.pack.python.ruff" },
  { import = "astrocommunity.editing-support.conform-nvim" },
  { import = "astrocommunity.diagnostics.trouble-nvim" },
  { import = "astrocommunity.motion.flash-nvim" },
  { import = "astrocommunity.search.grug-far-nvim" },
  {
    -- Move grug-far from <Leader>s to <Leader>r. This has to stay right after its
    -- import: plugins/fff.lua is merged later and puts its own keys on <Leader>s.
    "AstroNvim/astrocore",
    opts = function(_, opts)
      for _, mode in ipairs { "n", "x" } do
        local maps = opts.mappings[mode] or {}
        for _, lhs in ipairs(vim.tbl_keys(maps)) do
          if vim.startswith(lhs, "<Leader>s") then
            maps["<Leader>r" .. lhs:sub(#"<Leader>s" + 1)] = maps[lhs]
            maps[lhs] = nil
          end
        end
      end
    end,
  },
}
