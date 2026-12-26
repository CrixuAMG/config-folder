-- Disabled in favour of superfile (see superfile.lua). Flip `enabled` back to true to restore.
return {
    {
        'barrettruth/canola.nvim',
        enabled = false,
        ---@module 'oil'
        ---@type oil.SetupOpts
        -- opts = {},
        -- Optional dependencies
        dependencies = { { "nvim-mini/mini.icons", opts = {} } },
        -- dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
        -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
        lazy = false,
        config = function(_, opts)
            require("oil").setup(opts)

            vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
        end,
    },
    {
        "JezerM/oil-lsp-diagnostics.nvim",
        enabled = false,
        dependencies = { "stevearc/oil.nvim" },
        opts = {}
    },
    {
        "malewicz1337/oil-git.nvim",
        enabled = false,
        dependencies = { "stevearc/oil.nvim" },
    },
}
