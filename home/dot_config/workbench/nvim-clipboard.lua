-- Source this only in a trusted terminal with OSC 52 clipboard support.
-- Set the provider before the first clipboard operation.
vim.g.clipboard = "osc52"
vim.opt.clipboard:append("unnamedplus")
