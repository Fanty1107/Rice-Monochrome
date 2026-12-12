 local M = {}

function M.setup()
  require('base16-colorscheme').setup({
    base00 = '#000000',
    base01 = '#170c0d',
    base02 = '#251515',
    base03 = '#746363',
    base04 = '#b6afaf',
    base05 = '#f3f2f2',
    base06 = '#f3f2f2',
    base07 = '#f3f2f2',
    base08 = '#ca1e1e',
    base09 = '#c2c270',
    base0A = '#c7996b',
    base0B = '#d77575',
    base0C = '#d9d9a6',
    base0D = '#dea1a1',
    base0E = '#dcbfa3',
    base0F = '#ead9c8',
  })

  local hi = function(group, opts)
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- telescope.nvim
  hi('TelescopeNormal',         { fg = '#f3f2f2',          bg = '#000000' })
  hi('TelescopeBorder',         { fg = '#746363',             bg = '#000000' })
  hi('TelescopePromptNormal',   { fg = '#f3f2f2',          bg = '#000000' })
  hi('TelescopePromptBorder',   { fg = '#746363',             bg = '#000000' })
  hi('TelescopePromptPrefix',   { fg = '#d77575',             bg = '#000000' })
  hi('TelescopePromptCounter',  { fg = '#b6afaf',  bg = '#000000' })
  hi('TelescopePromptTitle',    { fg = '#000000',             bg = '#d77575' })
  hi('TelescopePreviewTitle',   { fg = '#000000',             bg = '#c7996b' })
  hi('TelescopeResultsTitle',   { fg = '#000000',             bg = '#c2c270' })
  hi('TelescopeSelection',      { fg = '#f3f2f2',          bg = '#251515' })
  hi('TelescopeSelectionCaret', { fg = '#d77575',             bg = '#251515' })
  hi('TelescopeMatching',       { fg = '#d77575',             bold = true })

  -- mini.pick
  hi('MiniPickNormal',         { fg = '#f3f2f2',          bg = '#000000' })
  hi('MiniPickBorder',         { fg = '#746363',             bg = '#000000' })
  hi('MiniPickPrompt',   { fg = '#f3f2f2',          bg = '#000000' })
  hi('MiniPickPromptPrefix',   { fg = '#d77575',             bg = '#000000' })
  hi('MiniPickBorderText',    { fg = '#000000',             bg = '#d77575' })
  hi('MiniPickMatchCurrent',      { fg = '#f3f2f2',          bg = '#251515' })
  hi('MiniPickPromptCaret', { fg = '#d77575',             bg = '#251515' })
  hi('MiniPickMatchRanges',       { fg = '#d77575',             bold = true })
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
