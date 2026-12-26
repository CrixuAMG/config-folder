-- Disabled in favour of superfile (see superfile.lua). Flip `enabled` back to true to restore.
-- yazi.nvim: file manager in a floating window, configured to feel like oil.nvim.
--   -      open at the current file (like :Oil)
--   _      open at the cwd          (like oil's `_`)
--   inside yazi: <C-s> vsplit, <C-h> split, <C-t> tab, ` cd, q/<Esc> close, - parent dir
--   `nvim some/dir` opens yazi instead of netrw (netrw is disabled in config/options.lua)
return {
    {
        "mikavilpas/yazi.nvim",
        enabled = false,
        version = "*",
        event = "VeryLazy",
        dependencies = {
            { "nvim-lua/plenary.nvim", lazy = true },
            { "folke/snacks.nvim" },
        },
        keys = {
            { "-",       "<cmd>Yazi<cr>",        mode = { "n", "v" }, desc = "Yazi: open at current file" },
            { "_",       "<cmd>Yazi cwd<cr>",    desc = "Yazi: open at cwd" },
            { "<C-Up>",  "<cmd>Yazi toggle<cr>", desc = "Yazi: resume last session" },
        },
        ---@module "yazi"
        ---@type YaziConfig | {}
        opts = {
            -- Replace netrw: opening a directory opens yazi, like oil does
            open_for_directories = true,
            floating_window_scaling_factor = 0.9,
            yazi_floating_window_border = "rounded",
            keymaps = {
                show_help = "<f1>",
                -- oil.nvim's default bindings
                open_file_in_vertical_split = "<c-s>",
                open_file_in_horizontal_split = "<c-h>",
                open_file_in_tab = "<c-t>",
                change_working_directory = "`",
                -- moved off <c-s> to make room for the oil binding above
                grep_in_directory = "<c-f>",
                replace_in_directory = "<c-g>",
                cycle_open_buffers = "<tab>",
                copy_relative_path_to_selected_files = false, -- needs grealpath (brew coreutils)
                send_to_quickfix_list = "<c-q>",
            },
        },
        init = function()
            -- netrw is already disabled in config/options.lua; kept here so this spec stands alone
            vim.g.loaded_netrwPlugin = 1
        end,
    },
}
