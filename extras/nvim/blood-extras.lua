-- Blood theme for Omarchy: thin red text caret and red Visual selection in Neovim.
-- Installed to ~/.config/nvim/after/plugin/blood-extras.lua by extras/apply-blood-extras.sh.
-- Remove it with: apply-blood-extras.sh --revert

-- Syntax highlighting copied from the default code samples on blood-lang.org.
local SYNTAX = {
  ["Keyword"] = { fg = "#dc1f3a" },
  ["Statement"] = { fg = "#dc1f3a" },
  ["Conditional"] = { fg = "#dc1f3a" },
  ["Repeat"] = { fg = "#dc1f3a" },
  ["Exception"] = { fg = "#dc1f3a" },
  ["Define"] = { fg = "#dc1f3a" },
  ["Label"] = { fg = "#e2e2e2" },
  ["StorageClass"] = { fg = "#dc1f3a" },
  ["@keyword"] = { fg = "#dc1f3a" },
  ["@keyword.conditional"] = { fg = "#dc1f3a" },
  ["@keyword.coroutine"] = { fg = "#dc1f3a" },
  ["@keyword.debug"] = { fg = "#dc1f3a" },
  ["@keyword.function"] = { fg = "#dc1f3a" },
  ["@keyword.import"] = { fg = "#dc1f3a" },
  ["@keyword.repeat"] = { fg = "#dc1f3a" },
  ["@keyword.return"] = { fg = "#dc1f3a" },
  ["@keyword.storage"] = { fg = "#dc1f3a" },
  ["@keyword.exception"] = { fg = "#dc1f3a" },
  ["@keyword.type"] = { fg = "#dc1f3a" },
  ["@type.qualifier"] = { fg = "#dc1f3a" },
  ["@label.keyword"] = { fg = "#dc1f3a" },
  ["Include"] = { fg = "#dc1f3a" },
  ["PreCondit"] = { fg = "#dc1f3a" },
  ["Boolean"] = { fg = "#dc1f3a" },
  ["@boolean"] = { fg = "#dc1f3a" },
  ["@lsp.type.keyword"] = { fg = "#dc1f3a" },
  ["Type"] = { fg = "#a8a195" },
  ["Structure"] = { fg = "#a8a195" },
  ["Typedef"] = { fg = "#a8a195" },
  ["@constructor"] = { fg = "#a8a195" },
  ["@constructor.tsx"] = { fg = "#a8a195" },
  ["@lsp.type.class"] = { fg = "#a8a195" },
  ["@lsp.type.enum"] = { fg = "#a8a195" },
  ["@lsp.type.interface"] = { fg = "#a8a195" },
  ["@lsp.type.struct"] = { fg = "#a8a195" },
  ["@lsp.type.type"] = { fg = "#a8a195" },
  ["@lsp.type.typeParameter"] = { fg = "#a8a195" },
  ["@type"] = { fg = "#a8a195" },
  ["@type.builtin"] = { fg = "#a8a195" },
  ["@type.definition"] = { fg = "#a8a195" },
  ["Function"] = { fg = "#ffffff" },
  ["PreProc"] = { fg = "#ffffff" },
  ["Macro"] = { fg = "#ffffff" },
  ["@function"] = { fg = "#ffffff" },
  ["@attribute"] = { fg = "#ffffff" },
  ["@annotation"] = { fg = "#ffffff" },
  ["@lsp.type.function"] = { fg = "#ffffff" },
  ["@lsp.type.method"] = { fg = "#ffffff" },
  ["@lsp.type.decorator"] = { fg = "#ffffff" },
  ["@lsp.type.macro"] = { fg = "#ffffff" },
  ["@lsp.type.attribute"] = { fg = "#ffffff" },
  ["@keyword.directive"] = { fg = "#ffffff" },
  ["@keyword.directive.define"] = { fg = "#ffffff" },
  ["Tag"] = { fg = "#ffffff" },
  ["@tag"] = { fg = "#ffffff" },
  ["@function.builtin"] = { fg = "#ffffff" },
  ["Constant"] = { fg = "#d1bc8c" },
  ["String"] = { fg = "#d1bc8c" },
  ["Character"] = { fg = "#d1bc8c" },
  ["Number"] = { fg = "#d1bc8c" },
  ["Float"] = { fg = "#d1bc8c" },
  ["SpecialChar"] = { fg = "#d1bc8c" },
  ["@constant"] = { fg = "#d1bc8c" },
  ["@constant.builtin"] = { fg = "#d1bc8c" },
  ["@constant.macro"] = { fg = "#d1bc8c" },
  ["@number"] = { fg = "#d1bc8c" },
  ["@number.float"] = { fg = "#d1bc8c" },
  ["@string"] = { fg = "#d1bc8c" },
  ["@character"] = { fg = "#d1bc8c" },
  ["@lsp.type.string"] = { fg = "#d1bc8c" },
  ["@lsp.type.number"] = { fg = "#d1bc8c" },
  ["@lsp.type.regexp"] = { fg = "#d1bc8c" },
  ["@lsp.type.enumMember"] = { fg = "#d1bc8c" },
  ["Operator"] = { fg = "#686868" },
  ["Delimiter"] = { fg = "#686868" },
  ["@operator"] = { fg = "#686868" },
  ["@keyword.operator"] = { fg = "#686868" },
  ["@punctuation"] = { fg = "#686868" },
  ["@tag.delimiter"] = { fg = "#686868" },
  ["@tag.delimiter.tsx"] = { fg = "#686868" },
  ["@lsp.type.operator"] = { fg = "#686868" },
  ["Comment"] = { fg = "#686868", italic = true },
  ["SpecialComment"] = { fg = "#686868", italic = true },
  ["@comment"] = { fg = "#686868", italic = true },
  ["@lsp.type.comment"] = { fg = "#686868", italic = true },
  ["Identifier"] = { fg = "#e2e2e2" },
  ["Special"] = { fg = "#e2e2e2" },
  ["@variable"] = { fg = "#e2e2e2" },
  ["@property"] = { fg = "#e2e2e2" },
  ["@module"] = { fg = "#e2e2e2" },
  ["@namespace"] = { fg = "#e2e2e2" },
  ["@lsp.type.variable"] = { fg = "#e2e2e2" },
  ["@lsp.type.parameter"] = { fg = "#e2e2e2" },
  ["@lsp.type.property"] = { fg = "#e2e2e2" },
  ["@lsp.type.namespace"] = { fg = "#e2e2e2" },
  ["rustSigil"] = { fg = "#686868" },
  ["rustLifetime"] = { fg = "#ff4258" },
  ["rustLifetimeMarker"] = { fg = "#ff4258" },
  ["@lsp.type.lifetime"] = { fg = "#ff4258", bold = true },
  ["@label.rust"] = { fg = "#ff4258", bold = true },
  ["@label"] = { fg = "#e2e2e2" },
}

-- Language-specific captures (@string.rust, @keyword.return.lua, ...) inherit
-- the most specific rule above.
local function syntax_for(name)
  local key = name
  while key do
    if SYNTAX[key] then return SYNTAX[key] end
    if key:sub(1, 1) ~= "@" then return nil end
    key = key:match("^(.*)%.[^.]+$")
  end
  return nil
end

local function collect_syntax(names)
  local result = {}
  for _, name in ipairs(names) do
    -- Keep Markdown markup as the colorscheme defines it.
    if not name:match("%.markdown") and not name:match("^@markup") then
      local h = syntax_for(name)
      if h then result[name] = vim.deepcopy(h) end
    end
  end
  for name, h in pairs(SYNTAX) do result[name] = vim.deepcopy(h) end
  return result
end

local RED = "#dc1f3a"

-- ver25 = vertical bar 25% of the cell width (thin beam).
local GUICURSOR = table.concat({
  "n-v-c-sm:ver25",
  "i-ci-ve:ver25",
  "r-cr-o:hor20",
}, ",")

local function apply()
  for name, h in pairs(collect_syntax(vim.fn.getcompletion("", "highlight"))) do
    vim.api.nvim_set_hl(0, name, h)
  end
  vim.api.nvim_set_hl(0, "Normal", { fg = "#e2e2e2", bg = "#0a0a0a" })
  vim.api.nvim_set_hl(0, "NormalNC", { fg = "#e2e2e2", bg = "#0a0a0a" })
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
