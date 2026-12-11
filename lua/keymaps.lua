-- [[ Basic Keymaps ]]
--  See `:help vim.keymap.set()`

-- Clear highlights on search when pressing <Esc> in normal mode
--  See `:help hlsearch`
vim.keymap.set('n', '<Esc>', '<Cmd>nohlsearch<CR>')

-- Diagnostic Config & Keymaps
--  See `:help vim.diagnostic.Opts`
vim.diagnostic.config {
    update_in_insert = false,
    severity_sort = true,
    float = { border = 'rounded', source = 'if_many' },
    underline = { severity = { min = vim.diagnostic.severity.WARN } },

    -- Can switch between these as you prefer
    virtual_text = true,   -- Text shows up at the end of the line
    virtual_lines = false, -- Text shows up underneath the line, with virtual lines

    -- Open a non-focused float when jumping between diagnostics.
    jump = {
        on_jump = function(_, bufnr)
            vim.diagnostic.open_float { bufnr = bufnr, scope = 'cursor', focus = false }
        end,
    },
}

vim.keymap.set('n', '<leader>q', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

-- Exit terminal mode in the builtin terminal with a shortcut that is a bit easier
-- for people to discover. Otherwise, you normally need to press <C-\><C-n>, which
-- is not what someone will guess without a bit more experience.
--
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })

-- TIP: Disable arrow keys in normal mode
-- vim.keymap.set('n', '<left>', '<Cmd>echo "Use h to move!!"<CR>')
-- vim.keymap.set('n', '<right>', '<Cmd>echo "Use l to move!!"<CR>')
-- vim.keymap.set('n', '<up>', '<Cmd>echo "Use k to move!!"<CR>')
-- vim.keymap.set('n', '<down>', '<Cmd>echo "Use j to move!!"<CR>')

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- NOTE: Some terminals have colliding keymaps or are not able to send distinct keycodes
vim.keymap.set('n', '<C-S-Left>', '<C-w>H', { desc = 'Move window to the left' })
vim.keymap.set('n', '<C-S-Right>', '<C-w>L', { desc = 'Move window to the right' })
vim.keymap.set('n', '<C-S-Down>', '<C-w>J', { desc = 'Move window to the lower' })
vim.keymap.set('n', '<C-S-Up>', '<C-w>K', { desc = 'Move window to the upper' })

-- [[ Basic Autocommands ]]
--  See `:help lua-guide-autocommands`

-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Highlight when yanking (copying) text',
    group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
    callback = function() vim.hl.on_yank() end,
})

-- vim: ts=2 sts=2 sw=2 et

-- Copilot AI keymaps
vim.keymap.set('n', '<leader>ct', '<Cmd>Copilot toggle<CR>', { desc = '[C]opilot [T]oggle Buffer Status' })
vim.keymap.set('n', '<leader>cs', '<Cmd>Copilot status<CR>', { desc = '[C]opilot [S]tatus' })
vim.keymap.set('n', '<leader>cl', '<Cmd>Copilot model list<CR>', { desc = '[C]opilot [L]ist Models' })
vim.keymap.set('n', '<leader>cp', '<Cmd>Copilot panel<CR>', { desc = '[C]opilot [P]anel' })
vim.keymap.set('n', '<leader>ca', '<Cmd>Copilot suggestion toggle_auto_trigger<CR>',
    { desc = '[C]opilot Toggle [A]uto Trigger' })
vim.keymap.set('n', '<leader>cd', '<Cmd>Copilot disable<CR>', { desc = '[C]opilot [D]isable' })
vim.keymap.set('n', '<leader>ce', '<Cmd>Copilot enable<CR>', { desc = '[C]opilot [E]nable' })


-- Oil file explorer
vim.keymap.set('n', '<leader>e', '<Cmd>Oil --float<CR>', { desc = '[E]xplore files' })

-- better movement in wrapped text
vim.keymap.set('n', 'j', function() return vim.v.count == 0 and 'gj' or 'j' end,
    { expr = true, silent = true, desc = 'Down (wrap-aware)' })
vim.keymap.set('n', 'k', function() return vim.v.count == 0 and 'gk' or 'k' end,
    { expr = true, silent = true, desc = 'Up (wrap-aware)' })

-- Change window size
vim.keymap.set('n', '<C-Up>', '<C-w>+', { desc = 'Increase window height' })
vim.keymap.set('n', '<C-Down>', '<C-w>-', { desc = 'Decrease window height' })
vim.keymap.set('n', '<C-Left>', '<C-w><', { desc = 'Decrease window width' })
vim.keymap.set('n', '<C-Right>', '<C-w>>', { desc = 'Increase window width' })

-- Move lines
vim.keymap.set('n', '<A-j>', '<Cmd>m .+1<CR>==', { desc = 'Move line down' })
vim.keymap.set('n', '<A-k>', '<Cmd>m .-2<CR>==', { desc = 'Move line up' })
vim.keymap.set('v', '<A-j>', "<Cmd>m '>+1<CR>gv=gv", { desc = 'Move selection down' })
vim.keymap.set('v', '<A-k>', "<Cmd>m '<-2<CR>gv=gv", { desc = 'Move selection up' })

-- Indent lines
vim.keymap.set('v', '<', '<gv', { desc = 'Indent left and reselect' })
vim.keymap.set('v', '>', '>gv', { desc = 'Indent right and reselect' })

-- Join lines
vim.keymap.set('n', 'J', 'mzJ`z', { desc = 'Join lines and keep cursor position' })

-- Save file
vim.keymap.set({ 'n' }, '<M-w>', '<Cmd>w<CR>', { desc = 'Save file' })
vim.keymap.set({ 'i' }, '<M-w>', '<ESC><Cmd>w<CR>a', { desc = 'Save file' })

-- Close window
vim.keymap.set('n', '<M-q>', '<Cmd>q<CR>', { desc = 'Close window' })
vim.keymap.set('i', '<M-q>', '<ESC><Cmd>q<CR>', { desc = 'Close window' })
vim.keymap.set('n', '<M-Q>', '<Cmd>qa<CR>', { desc = 'Close all windows' })
vim.keymap.set('i', '<M-Q>', '<ESC><Cmd>qa<CR>', { desc = 'Close all windows' })

-- Create new tab
vim.keymap.set('n', '<C-n>', '<Cmd>tabe<CR>', { desc = 'Create new tab' })

-- Make terminal splits
vim.api.nvim_set_keymap('n', '<leader>mtv', '<Cmd>vsplit | terminal<CR>',
    { noremap = true, silent = true, desc = '[M]ake [T]erminal ([V]ertical Split)' })
vim.api.nvim_set_keymap('n', '<leader>mth', '<Cmd>split | terminal<CR>',
    { noremap = true, silent = true, desc = '[M]ake [T]erminal ([H]orizontal Split)' })
-- Make splits
vim.api.nvim_set_keymap('n', '<leader>msv', '<Cmd>vsplit<CR>',
    { noremap = true, silent = true, desc = '[M]ake [S]plit [V]ertical' })
vim.api.nvim_set_keymap('n', '<leader>msh', '<Cmd>split<CR>',
    { noremap = true, silent = true, desc = '[M]ake [S]plit [H]orizontal' })
-- Make tabs
vim.api.nvim_set_keymap('n', '<leader>mn', '<Cmd>tabnew | Oil<CR>',
    { noremap = true, silent = true, desc = '[M]ake [N]ew Tab' })

-- Clear extra cursors
vim.keymap.set('n', '<C-S-l>', function()
    local namespace = vim.api.nvim_create_namespace 'nvim.multicursor'
    vim.api.nvim_buf_clear_namespace(0, namespace, 0, -1)
end, { desc = 'Clear extra cursors' })

-- Insert new line without entering insert mode and remain on current line
-- Supports count to insert multiple lines
vim.keymap.set('n', '<CR>', function()
    local count = vim.v.count1
    local row, col = unpack(vim.api.nvim_win_get_cursor(0))
    local cur_line = vim.api.nvim_buf_get_lines(0, row - 1, row, false)[1] or ''
    local indent = cur_line:match '^%s*' or ''
    local lines = {}
    for i = 1, count do
        lines[i] = indent
    end
    vim.api.nvim_buf_set_lines(0, row, row, true, lines)
    vim.api.nvim_win_set_cursor(0, { row, col })
end, { remap = false, silent = true, desc = 'Insert new line(s) below without entering insert mode' })
vim.keymap.set('n', '<S-CR>', function()
    local count = vim.v.count1
    local row, col = unpack(vim.api.nvim_win_get_cursor(0))
    local cur_line = vim.api.nvim_buf_get_lines(0, row - 1, row, false)[1] or ''
    local indent = cur_line:match '^%s*' or ''
    local lines = {}
    for i = 1, count do
        lines[i] = indent
    end
    local start = row - 1
    vim.api.nvim_buf_set_lines(0, start, start, true, lines)
    vim.api.nvim_win_set_cursor(0, { row + count, col })
end, { remap = false, silent = true, desc = 'Insert new line(s) above without entering insert mode' })
