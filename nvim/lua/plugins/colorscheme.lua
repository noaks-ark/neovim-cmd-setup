-- everforest is the active theme. Every other theme loads on `:colorscheme <name>`.
local function lazy_theme(repo)
  return { repo, lazy = true }
end

return {
  { "LazyVim/LazyVim", opts = { colorscheme = "everforest" } },

  {
    "sainnhe/everforest",
    lazy = false,
    priority = 1000,
    init = function()
      -- Follow the macOS appearance at startup.
      local handle = io.popen("defaults read -g AppleInterfaceStyle 2>/dev/null")
      local result = handle and handle:read("*a") or ""
      if handle then
        handle:close()
      end

      if result:match("Dark") then
        vim.o.background = "dark"
        vim.g.everforest_background = "hard"
        -- Shift the whole bg stack down so cursorline/statusline/floats keep
        -- their relative contrast against the near-black bg used in Ghostty's
        -- EverforestDarker theme.
        vim.g.everforest_colors_override = {
          bg_dim = { "#060909", "232" },
          bg0 = { "#0b0f10", "233" },
          bg1 = { "#141a1c", "234" },
          bg2 = { "#1e2428", "235" },
          bg3 = { "#282f33", "236" },
        }
      else
        vim.o.background = "light"
        vim.g.everforest_background = "medium"
        -- Must be a Dictionary on the Vimscript side; a plain {} becomes a List.
        vim.g.everforest_colors_override = vim.empty_dict()
      end
    end,
  },

  lazy_theme("tiagovla/tokyodark.nvim"),
  lazy_theme("Mofiqul/dracula.nvim"),
  lazy_theme("olimorris/onedarkpro.nvim"),
  lazy_theme("scottmckendry/cyberdream.nvim"),
  lazy_theme("nyoom-engineering/oxocarbon.nvim"),
  lazy_theme("junegunn/seoul256.vim"),
  lazy_theme("zefei/cake16"),
  lazy_theme("rakr/vim-one"),
  lazy_theme("rakr/vim-two-firewatch"),
  lazy_theme("morhetz/gruvbox"),
  lazy_theme("followLemmi/cyberneon.nvim"),
  lazy_theme("Old-Farmer/noctis-nvim"),
  lazy_theme("bergholmm/cursor-dark.nvim"),

  {
    "sainnhe/sonokai",
    lazy = true,
    init = function()
      vim.g.sonokai_enable_italic = true
    end,
  },

  {
    "rebelot/kanagawa.nvim",
    lazy = true,
    opts = {
      colors = {
        theme = {
          all = {
            ui = {
              bg_gutter = "none",
            },
          },
        },
      },
      overrides =
        ---@param colors KanagawaColors
        function(colors)
          local theme = colors.theme

          colors.theme.ui.bg_gutter = theme.ui.bg

          local makeDiagnosticColor = function(color)
            local c = require("kanagawa.lib.color")
            return { fg = color, bg = c(color):blend(theme.ui.bg, 0.95):to_hex() }
          end

          return {
            NormalFloat = { bg = "none" },
            FloatBorder = { bg = "none" },
            FloatTitle = { bg = "none" },

            -- Save an hlgroup with dark background and dimmed foreground
            -- so that you can use it where your still want darker windows.
            -- E.g.: autocmd TermOpen * setlocal winhighlight=Normal:NormalDark
            NormalDark = { fg = theme.ui.fg_dim, bg = theme.ui.bg_m3 },

            -- Popular plugins that open floats will link to NormalFloat by default;
            -- set their background accordingly if you wish to keep them dark and borderless
            LazyNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },
            MasonNormal = { bg = theme.ui.bg_m3, fg = theme.ui.fg_dim },

            -- TelescopeTitle = { fg = theme.ui.special, bold = true },
            -- TelescopePromptNormal = { bg = theme.ui.bg_p1 },
            TelescopePromptBorder = { fg = theme.ui.bg_p2, bg = theme.ui.bg },
            -- TelescopeResultsNormal = { fg = theme.ui.fg_dim, bg = theme.ui.bg_m1 },
            TelescopeResultsBorder = { fg = theme.ui.bg_p2, bg = theme.ui.bg },
            -- TelescopePreviewNormal = { bg = theme.ui.bg_dim },
            TelescopePreviewBorder = { fg = theme.ui.bg_p2, bg = theme.ui.bg },

            Pmenu = { fg = theme.ui.shade0, bg = theme.ui.bg_p1 }, -- add `blend = vim.o.pumblend` to enable transparency
            PmenuSel = { fg = "NONE", bg = theme.ui.bg_p2 },
            PmenuSbar = { bg = theme.ui.bg_m1 },
            PmenuThumb = { bg = theme.ui.bg_p2 },

            DiagnosticVirtualTextHint = makeDiagnosticColor(theme.diag.hint),
            DiagnosticVirtualTextInfo = makeDiagnosticColor(theme.diag.info),
            DiagnosticVirtualTextWarn = makeDiagnosticColor(theme.diag.warning),
            DiagnosticVirtualTextError = makeDiagnosticColor(theme.diag.error),

            NoiceCmdlineIcon = {
              bg = theme.ui.bg,
              fg = theme.ui.special,
            },

            NoiceCmdlineIconSearch = {
              bg = theme.ui.bg,
              fg = theme.ui.special,
            },

            NoiceCmdlinePopup = {
              bg = theme.ui.bg,
              fg = theme.ui.fg,
            },
            NoiceCmdlinePopupBorder = {
              bg = theme.ui.bg,
              fg = theme.ui.bg_p2,
            },

            NoicePopupBorder = {
              bg = theme.ui.bg,
              fg = colors.palette.roninYellow,
            },

            NoiceCmdlinePopupBorderSearch = {
              bg = theme.ui.bg,
              fg = colors.palette.roninYellow,
            },

            NoiceCmdlinePrompt = {
              bg = theme.ui.bg,
              fg = colors.palette.roninYellow,
            },

            LazyGitFloat = {
              bg = theme.ui.bg,
              fg = colors.palette.fujiWhite,
            },
            LazyGitBorder = {
              bg = theme.ui.bg,
              fg = theme.ui.bg_p2,
            },
          }
        end,
    },
  },
}
