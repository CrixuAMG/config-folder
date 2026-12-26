-- superfile (spf) in a floating window; local plugin in nvim/local/superfile.nvim.
-- Inspired by anaypurohit0907/Superfile.nvim, but opens the picked file in nvim
-- (via `spf --chooser-file`) instead of just running spf in a :terminal.
--   -   open at the current file's directory
--   _   open at the cwd
--   inside spf: open a file (enter/e) to edit it in nvim, q to quit
--   `nvim some/dir` opens spf (netrw is disabled in config/options.lua)
return {
    {
        dir = vim.fn.stdpath("config") .. "/local/superfile.nvim",
        name = "superfile.nvim",
        lazy = false, -- needed so `nvim some/dir` is caught
        opts = {},
        keys = {
            { "-", function() require("superfile").open() end, desc = "Superfile: open at current file" },
            { "_", function() require("superfile").open(vim.fn.getcwd()) end, desc = "Superfile: open at cwd" },
        },
    },
}
