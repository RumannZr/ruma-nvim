 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#232323',
    base01 = '#292929',
    base02 = '#333333',
    base03 = '#6d6d6d',
    base04 = '#929292',
    base05 = '#c2c2c2',
    base06 = '#c2c2c2',
    base07 = '#c2c2c2',
    base08 = '#a05b71',
    base09 = '#d4a2ac',
    base0A = '#c9afba',
    base0B = '#cc7e8b',
    base0C = '#e996a6',
    base0D = '#e996a4',
    base0E = '#e996b9',
    base0F = '#f4bed5',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#c2c2c2',          bg = '#232323' })
  hi('TelescopeBorder',         { fg = '#6d6d6d',             bg = '#232323' })
  hi('TelescopePromptNormal',   { fg = '#c2c2c2',          bg = '#232323' })
  hi('TelescopePromptBorder',   { fg = '#6d6d6d',             bg = '#232323' })
  hi('TelescopePromptPrefix',   { fg = '#cc7e8b',             bg = '#232323' })
  hi('TelescopePromptCounter',  { fg = '#929292',  bg = '#232323' })
  hi('TelescopePromptTitle',    { fg = '#232323',             bg = '#cc7e8b' })
  hi('TelescopePreviewTitle',   { fg = '#232323',             bg = '#c9afba' })
  hi('TelescopeResultsTitle',   { fg = '#232323',             bg = '#d4a2ac' })
  hi('TelescopeSelection',      { fg = '#c2c2c2',          bg = '#333333' })
  hi('TelescopeSelectionCaret', { fg = '#cc7e8b',             bg = '#333333' })
  hi('TelescopeMatching',       { fg = '#cc7e8b',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#c2c2c2',          bg = '#232323' })
  hi('MiniPickBorder',         { fg = '#6d6d6d',             bg = '#232323' })
  hi('MiniPickPrompt',   { fg = '#c2c2c2',          bg = '#232323' })
  hi('MiniPickPromptPrefix',   { fg = '#cc7e8b',             bg = '#232323' })
  hi('MiniPickBorderText',    { fg = '#232323',             bg = '#cc7e8b' })
  hi('MiniPickMatchCurrent',      { fg = '#c2c2c2',          bg = '#333333' })
  hi('MiniPickPromptCaret', { fg = '#cc7e8b',             bg = '#333333' })
  hi('MiniPickMatchRanges',       { fg = '#cc7e8b',             bold = true })
end

-- Register a signal handler for SIGUSR1 (matugen updates).
-- The handler re-requires this module, which re-runs the code below, so the
-- previous handle is stopped first; otherwise handlers double on every signal.
if _G.__matugen_signal then
  _G.__matugen_signal:stop()
  _G.__matugen_signal:close()
end

local signal = vim.uv.new_signal()
_G.__matugen_signal = signal
signal:start(
  'sigusr1',
  vim.schedule_wrap(function()
    package.loaded['matugen'] = nil
    require('matugen').setup()
  end)
)

return M
