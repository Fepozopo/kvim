-- Neo-tree is a Neovim plugin to browse the file system
-- https://github.com/nvim-neo-tree/neo-tree.nvim

-- Install Neo-tree and its UI, filesystem, and icon dependencies.
vim.pack.add {
    { src = 'https://github.com/nvim-neo-tree/neo-tree.nvim', version = vim.version.range '*' },
    'https://github.com/nvim-lua/plenary.nvim',
    'https://github.com/nvim-tree/nvim-web-devicons',
    'https://github.com/MunifTanjim/nui.nvim',
}

vim.keymap.set('n', '\\', '<Cmd>Neotree reveal<CR>', { desc = 'NeoTree reveal', silent = true })

-- Keep directory buffers in netrw and show hidden files in the right-hand tree.
require('neo-tree').setup {
    filesystem = {
        hijack_netrw_behavior = 'disabled',
        window = {
            mappings = {
                ['\\'] = 'close_window',
            },
            position = 'right',
        },
        filtered_items = {
            visible = true,
            hide_dotfiles = false,
            hide_gitignored = false,
        },
    },
    open_at_startup = false,
}
