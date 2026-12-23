local specs, colorscheme = require("omarchy_theme").read()

-- Drop the background so the terminal's own background shows through.
local transparent = {
  "Normal",
  "NormalNC",
  "NormalFloat",
  "FloatBorder",
  "Pmenu",
  "Terminal",
  "EndOfBuffer",
  "FoldColumn",
  "Folded",
  "SignColumn",
  "LineNr",
  "CursorLineNr",
  "WhichKeyFloat",
  "NeoTreeNormal",
  "NeoTreeNormalNC",
  "NeoTreeVertSplit",
  "NeoTreeWinSeparator",
  "NeoTreeEndOfBuffer",
}

---@type LazySpec
return {
  specs,
  { "AstroNvim/astroui", opts = { colorscheme = colorscheme } },
  {
    "AstroNvim/astrocore",
    opts = {
      autocmds = {
        transparent_background = {
          {
            event = "ColorScheme",
            desc = "Make the background transparent",
            callback = function()
              for _, name in ipairs(transparent) do
                local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
                hl.bg, hl.ctermbg = nil, nil
                vim.api.nvim_set_hl(0, name, hl)
              end
            end,
          },
        },
        omarchy_theme = {
          {
            event = "VimEnter",
            desc = "Follow Omarchy theme switches",
            callback = function() require("omarchy_theme").watch() end,
          },
        },
      },
    },
  },
}
