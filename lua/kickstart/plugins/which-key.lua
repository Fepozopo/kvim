--- Return the GitHub URL for a plugin repository.
---@param repo string Repository owner and name.
---@return string url
local function gh(repo) return 'https://github.com/' .. repo end

-- Install which-key to display available keybinds.
vim.pack.add { gh 'folke/which-key.nvim' }
-- Register the existing key groups without delaying the popup.
require('which-key').setup {
  delay = 0,
  icons = { mappings = vim.g.have_nerd_font },
  spec = {
    { '<leader>s', group = '[S]earch',    mode = { 'n', 'v' } },
    { '<leader>t', group = '[T]oggle' },
    { '<leader>h', group = 'Git [H]unk',  mode = { 'n', 'v' } }, -- Enable gitsigns recommended keymaps first
    { 'gr',        group = 'LSP Actions', mode = { 'n' } },
    { '<leader>a', group = '[A]I' },
    mode = { 'n', 'v' },
    { '<leader>c',  group = '[C]opilot' },
    { '<leader>m',  group = '[M]ake' },
    { '<leader>ms', group = '[S]plit' },
    { '<leader>mt', group = '[T]erminal' },
    { 'gQ',         desc = 'Restore multicursors', mode = 'n' },

  },
}

-- vim: ts=2 sts=2 sw=2 et
