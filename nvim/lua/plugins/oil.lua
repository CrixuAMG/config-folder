return {
    {
        'barrettruth/canola.nvim',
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
        dependencies = { "stevearc/oil.nvim" },
        opts = {}
    },
    {
        "malewicz1337/oil-git.nvim",
        dependencies = { "stevearc/oil.nvim" },
    },
}
