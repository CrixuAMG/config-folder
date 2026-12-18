return {
    -- {
    --     dir = vim.fn.expand("~/Code/ai/nes/pairo-engine/packages/nvim"),
    --     name = "pairo.nvim",
    --     opts = {
    --         endpoint = "http://127.0.0.1:7420",
    --         timeout = 30,
    --         model = "qwen2.5-coder:7b",
    --     },
    -- },
    {
        dir = "~/Code/ai/cairn/clients/nvim",
        config = function()
            require("cairn").setup({ keymaps = { accept = "<C-y>", dismiss = "<C-n>" } })
        end
    },
}
