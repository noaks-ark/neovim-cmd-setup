return {
  "prosk-sudo/codewars.nvim",
  version = "*", -- pin to tagged releases; remove to track main
  cmd = "CW",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    -- `lazy = true` is explicit because `defaults.lazy = false` in config/lazy.lua
    -- otherwise loads these at startup.
    { "nvim-telescope/telescope.nvim", lazy = true }, -- kata picker / language picker
    -- optional
    { "tadmccorkle/markdown.nvim", lazy = true }, -- markdown rendering in description
  },
  opts = {},
}
