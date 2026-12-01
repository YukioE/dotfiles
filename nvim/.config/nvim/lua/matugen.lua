 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#211f1c',
    base01 = '#2c2926',
    base02 = '#37342f',
    base03 = '#6c6964',
    base04 = '#b5b3b0',
    base05 = '#f3f2f2',
    base06 = '#f3f2f2',
    base07 = '#f3f2f2',
    base08 = '#fd4663',
    base09 = '#a1a38f',
    base0A = '#a5a18d',
    base0B = '#b3a898',
    base0C = '#c4c5b9',
    base0D = '#c9c1b6',
    base0E = '#c7c4b8',
    base0F = '#dddcd4',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#f3f2f2',          bg = '#211f1c' })
  hi('TelescopeBorder',         { fg = '#6c6964',             bg = '#211f1c' })
  hi('TelescopePromptNormal',   { fg = '#f3f2f2',          bg = '#211f1c' })
  hi('TelescopePromptBorder',   { fg = '#6c6964',             bg = '#211f1c' })
  hi('TelescopePromptPrefix',   { fg = '#b3a898',             bg = '#211f1c' })
  hi('TelescopePromptCounter',  { fg = '#b5b3b0',  bg = '#211f1c' })
  hi('TelescopePromptTitle',    { fg = '#211f1c',             bg = '#b3a898' })
  hi('TelescopePreviewTitle',   { fg = '#211f1c',             bg = '#a5a18d' })
  hi('TelescopeResultsTitle',   { fg = '#211f1c',             bg = '#a1a38f' })
  hi('TelescopeSelection',      { fg = '#f3f2f2',          bg = '#37342f' })
  hi('TelescopeSelectionCaret', { fg = '#b3a898',             bg = '#37342f' })
  hi('TelescopeMatching',       { fg = '#b3a898',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#f3f2f2',          bg = '#211f1c' })
  hi('MiniPickBorder',         { fg = '#6c6964',             bg = '#211f1c' })
  hi('MiniPickPrompt',   { fg = '#f3f2f2',          bg = '#211f1c' })
  hi('MiniPickPromptPrefix',   { fg = '#b3a898',             bg = '#211f1c' })
  hi('MiniPickBorderText',    { fg = '#211f1c',             bg = '#b3a898' })
  hi('MiniPickMatchCurrent',      { fg = '#f3f2f2',          bg = '#37342f' })
  hi('MiniPickPromptCaret', { fg = '#b3a898',             bg = '#37342f' })
  hi('MiniPickMatchRanges',       { fg = '#b3a898',             bold = true })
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
