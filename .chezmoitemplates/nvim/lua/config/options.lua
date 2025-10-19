local util = require("util")

vim.api.nvim_create_user_command("Search", function(opts)
  util.open_url("https://www.google.com/search?q=" .. opts.fargs[1])
end, { nargs = 1 })

vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.root_spec = {
  ".git",
  "cwd",
}
vim.g.snacks_animate = false

vim.opt.clipboard = ""
vim.opt.colorcolumn = "80"
vim.opt.fillchars = { eob = " " }
vim.opt.gdefault = true
vim.opt.guifont = "Comic Code Ligatures,Symbols Nerd Font:h"
  .. (jit.os == "OSX" and "19" or "15")
vim.opt.keywordprg = ":Search"
vim.opt.linebreak = true
vim.opt.pumblend = 10
vim.opt.report = 999
vim.opt.sessionoptions = {
  "buffers",
  "curdir",
  "localoptions",
  "tabpages",
  "winpos",
  "winsize",
}

if jit.os == "Windows" then
  vim.opt.shell = "sh"
  vim.opt.shellcmdflag = "-c"
  vim.opt.shellxquote = ""
end

vim.opt.title = true
vim.opt.titlestring = (vim.env.TITLE_PREFIX or "") .. "%F"
vim.opt.winblend = 10
vim.opt.wrap = true

vim.filetype.add({
  extension = {
    mdx = "markdown",
  },
  pattern = {
    [".*bigqueryrc"] = "dosini",
    [".*sqlfluff"] = "cfg",
    [".*wslconfig"] = "dosini",
  },
})

if vim.g.neovide then
  vim.g.neovide_cursor_vfx_mode = "pixiedust"
  vim.g.neovide_cursor_vfx_particle_density = 50
  vim.g.neovide_cursor_vfx_particle_lifetime = 2
  vim.g.neovide_input_macos_option_key_is_meta = "both"
  vim.g.neovide_opacity = 0.95
  vim.g.neovide_underline_stroke_scale = 2.5
end
