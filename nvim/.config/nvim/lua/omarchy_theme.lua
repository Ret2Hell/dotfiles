-- Omarchy writes the active theme as LazyVim specs, with the colorscheme name in
-- a "LazyVim/LazyVim" entry. Translate that so LazyVim itself is never installed.
local M = {}

M.path = vim.fn.expand "~/.local/state/omarchy/current/theme/neovim.lua"

--- Read the active theme.
---@return table[] specs theme plugin specs, without the LazyVim entry
---@return string? colorscheme
function M.read()
  local ok, theme = pcall(dofile, M.path)
  if not ok or type(theme) ~= "table" then return {}, nil end
  if type(theme[1]) == "string" then theme = { theme } end

  local specs, colorscheme = {}, nil
  for _, spec in ipairs(theme) do
    if type(spec) == "table" and spec[1] == "LazyVim/LazyVim" then
      colorscheme = vim.tbl_get(spec, "opts", "colorscheme") or colorscheme
    else
      table.insert(specs, spec)
    end
  end
  return specs, colorscheme
end

local function apply()
  local specs, colorscheme = M.read()
  if not colorscheme then return end

  -- Re-read the specs so lazy.nvim sees the new theme's plugin and options.
  require("lazy.core.plugin").load()
  local plugins = require("lazy.core.config").plugins
  for _, spec in ipairs(specs) do
    local name = spec.name or require("lazy.core.plugin").Spec.get_name(spec[1])
    local plugin = plugins[name]
    if plugin then
      if not plugin._.installed then require("lazy").install { plugins = { name }, wait = true, show = false } end
      require("lazy.core.loader").reload(plugins[name])
    end
  end

  vim.o.background = "dark" -- light themes set this to light themselves
  local ok, err = pcall(vim.cmd.colorscheme, colorscheme)
  if not ok then vim.notify("Omarchy theme: " .. err, vim.log.levels.WARN) end
  vim.cmd "redraw!"
end

--- Follow Omarchy theme switches in running instances.
function M.watch()
  if M.poll then return end
  M.poll = assert(vim.uv.new_fs_poll())
  M.poll:start(M.path, 1000, function(err)
    if not err then vim.schedule(apply) end
  end)
end

return M
