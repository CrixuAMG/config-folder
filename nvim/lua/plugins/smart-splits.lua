return {
    'smart-splits-nvim/smart-splits.nvim',
    version = '^3.0.0',
    -- optional: install a backend
    dependencies = {
        {
            'smart-splits-nvim/backend-zellij-lua',
            main = 'smart-splits-backend-zellij-lua',
            opts = {
                --[[ backend-specific options go here ]]
            },
        },
    },
    opts = {
        mux = { backend = 'smart-splits-backend-zellij-lua' },
    },
    config = function()

        local smart_splits = require("smart-splits")

        smart_splits.setup({
            mux = {
                backend = "smart-splits-backend-zellij-lua",
            },

            move = {
                at_edge = "wrap",
                -- float = "previous",
            },

            resize = {
                amount = 3,
            },

            log = {
                level = "warn",
            },
        })

        local map = vim.keymap.set

        -- Navigate between Neovim windows and Zellij panes.
        map("n", "<C-h>", smart_splits.move_cursor_left, {
            desc = "Navigate left",
        })

        map("n", "<C-j>", smart_splits.move_cursor_down, {
            desc = "Navigate down",
        })

        map("n", "<C-k>", smart_splits.move_cursor_up, {
            desc = "Navigate up",
        })

        map("n", "<C-l>", smart_splits.move_cursor_right, {
            desc = "Navigate right",
        })

        -- Resize Neovim windows.
        map("n", "<A-h>", smart_splits.resize_left, {
            desc = "Resize left",
        })

        map("n", "<A-j>", smart_splits.resize_down, {
            desc = "Resize down",
        })

        map("n", "<A-k>", smart_splits.resize_up, {
            desc = "Resize up",
        })

        map("n", "<A-l>", smart_splits.resize_right, {
            desc = "Resize right",
        })

        -- Swap Neovim buffers between windows.
        map("n", "<leader><leader>h", smart_splits.swap_buf_left)
        map("n", "<leader><leader>j", smart_splits.swap_buf_down)
        map("n", "<leader><leader>k", smart_splits.swap_buf_up)
        map("n", "<leader><leader>l", smart_splits.swap_buf_right)

    end
}
