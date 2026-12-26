-- Rex forwards OSC 52 to the local clipboard, including from remote sessions.
if vim.env.TERM == "xterm-rex" then
  vim.g.clipboard = "osc52"
  vim.opt.clipboard:append("unnamedplus")
end
