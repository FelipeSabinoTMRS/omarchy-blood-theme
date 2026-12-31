-- Blood: uses Omarchy's aether.nvim with the Blood palette from colors.toml.
-- (Only applied when the theme folder is installed by hand; themes cloned with
-- `omarchy theme install` have .lua files skipped, and Omarchy then generates
-- this same aether.nvim setup from colors.toml.)
return {
  {
    "omacom/aether.nvim",
    branch = "v3",
    name = "aether",
    priority = 1000,
    opts = {
      colors = {
        bg = "#0a0a0a",
        dark_bg = "#090909",
        darker_bg = "#050505",
        lighter_bg = "#1c1c1c",

        fg = "#f2f2f2",
        dark_fg = "#686868",
        light_fg = "#a2a2a2",
        bright_fg = "#ffffff",
        muted = "#686868",

        red = "#f23652",
        yellow = "#d1bc8c",
        orange = "#e84c61",
        green = "#9ccb7e",
        cyan = "#9ff0d0",
        blue = "#c5b0ce",
        magenta = "#cdb8ff",
        brown = "#4b1a26",

        bright_red = "#ff4763",
        bright_yellow = "#ffe6a3",
        bright_green = "#d8fcf0",
        bright_cyan = "#9ff0d0",
        bright_blue = "#f1d5e3",
        bright_magenta = "#ff93ae",

        accent = "#dc1f3a",
        cursor = "#ffffff",
        foreground = "#f2f2f2",
        background = "#0a0a0a",
        selection = "#dc1f3a",
        selection_foreground = "#ffffff",
        selection_background = "#dc1f3a",
      },
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "aether",
    },
  },
}
