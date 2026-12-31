-- Blood theme for Omarchy: thin red text caret and red Visual selection in Neovim.
-- Installed to ~/.config/nvim/after/plugin/blood-extras.lua by extras/apply-blood-extras.sh.
-- Remove it with: apply-blood-extras.sh --revert

local RED = "#dc1f3a"

-- ver25 = vertical bar 25% of the cell width (thin beam).
local GUICURSOR = table.concat({
  "n-v-c-sm:ver25",
  "i-ci-ve:ver25",
  "r-cr-o:hor20",
}, ",")

local function apply()
  vim.opt.guicursor = GUICURSOR
  -- In GUIs the bar uses the Cursor background; in terminals Neovim asks the
  -- terminal for a bar cursor, which keeps the terminal's own (red) color.
  vim.api.nvim_set_hl(0, "Cursor", { fg = "#0a0a0a", bg = RED })
  vim.api.nvim_set_hl(0, "lCursor", { fg = "#0a0a0a", bg = RED })
  vim.api.nvim_set_hl(0, "TermCursor", { fg = "#0a0a0a", bg = RED })
  vim.api.nvim_set_hl(0, "Visual", { fg = "#ffffff", bg = RED })
  vim.api.nvim_set_hl(0, "VisualNOS", { fg = "#ffffff", bg = RED })
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("BloodExtras", { clear = true }),
  callback = function()
    apply()
  end,
})

apply()
