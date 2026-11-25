local source = debug.getinfo(1, "S").source:sub(2)
local nvim_dir = vim.fs.dirname(vim.fs.dirname(source))
local pairo_spec = dofile(vim.fs.joinpath(nvim_dir, "lua", "plugins", "pairo.lua"))[1]

assert(pairo_spec.dir == vim.fn.expand("~/Code/ai/nes/pairo-engine/packages/nvim"), "Unexpected Pairo plugin directory")
assert(pairo_spec.name == "pairo.nvim", "Unexpected Pairo plugin name")
assert(pairo_spec.opts.endpoint == "http://127.0.0.1:7420", "Unexpected Pairo endpoint")
assert(pairo_spec.opts.timeout == 30, "Unexpected Pairo timeout")

print("Pairo config test passed")
