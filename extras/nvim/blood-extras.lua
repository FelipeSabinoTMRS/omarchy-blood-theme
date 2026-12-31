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

-- Code diffs: blood-lang.org #store .ic-line. The site uses translucent
-- backgrounds; these are those colors flattened onto #0a0a0a.
local DIFF = {
  DiffAdd = { bg = "#1a2016" },
  DiffDelete = { fg = "#4e4547", bg = "#240d10" },
  DiffChange = { bg = "#1c1c1c" },
  DiffText = { fg = "#d1bc8c", bg = "#1c1c1c", bold = true },
  DiffTextAdd = { fg = "#d1bc8c", bg = "#1a2016", bold = true },

  Added = { fg = "#9ccb7e" },
  Removed = { fg = "#ff4258" },
  Changed = { fg = "#ff4258" },
  diffAdded = { fg = "#e2e2e2", bg = "#1a2016" },
  diffRemoved = { fg = "#9a9192", bg = "#240d10" },
  diffChanged = { fg = "#ff4258" },
  diffOldFile = { fg = "#a8a195" },
  diffNewFile = { fg = "#a8a195" },
  diffFile = { fg = "#a8a195" },
  diffIndexLine = { fg = "#686868" },
  diffLine = { fg = "#a8a195" },
  diffSubname = { fg = "#a8a195" },

  ["@diff.plus"] = { fg = "#e2e2e2", bg = "#1a2016" },
  ["@diff.minus"] = { fg = "#9a9192", bg = "#240d10" },
  ["@diff.delta"] = { fg = "#ff4258", bg = "#240d10" },

  GitSignsAdd = { fg = "#9ccb7e" },
  GitSignsChange = { fg = "#9ccb7e" },
  GitSignsDelete = { fg = "#ff4258" },
  GitSignsChangedelete = { fg = "#ff4258" },
  GitSignsTopdelete = { fg = "#ff4258" },
  GitSignsDeleteVirt = { fg = "#ff4258" },
  GitSignsDeleteVirtLn = { fg = "#9a9192", bg = "#240d10" },
  GitSignsAddLn = { bg = "#1a2016" },
  GitSignsChangeLn = { bg = "#240d10" },
  GitSignsAddInline = { fg = "#d1bc8c", bg = "#1a2016" },
  GitSignsChangeInline = { fg = "#ff4258", bg = "#240d10" },
  GitSignsAddPreview = { fg = "#e2e2e2", bg = "#1a2016" },
  GitSignsDeletePreview = { fg = "#9a9192", bg = "#240d10" },
  GitSignsAddNr = { fg = "#9ccb7e" },
  GitSignsChangeNr = { fg = "#9ccb7e" },
  GitSignsDeleteNr = { fg = "#ff4258" },

  DiffviewDiffAddAsDelete = { fg = "#9a9192", bg = "#240d10" },
  DiffviewPrimary = { fg = "#a8a195", bold = true },
  DiffviewFilePanelInsertions = { fg = "#9ccb7e" },
  DiffviewFilePanelDeletions = { fg = "#ff4258" },
  DiffviewStatusAdded = { fg = "#9ccb7e" },
  DiffviewStatusUntracked = { fg = "#9ccb7e" },
  DiffviewStatusDeleted = { fg = "#ff4258" },
}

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
  for name, h in pairs(DIFF) do
    vim.api.nvim_set_hl(0, name, vim.deepcopy(h))
  end
  vim.opt.guicursor = GUICURSOR
  -- In GUIs the bar uses the Cursor background; in terminals Neovim asks the
  -- terminal for a bar cursor, which keeps the terminal's own (red) color.
  vim.api.nvim_set_hl(0, "Cursor", { fg = "#0a0a0a", bg = RED })
  vim.api.nvim_set_hl(0, "lCursor", { fg = "#0a0a0a", bg = RED })
  vim.api.nvim_set_hl(0, "TermCursor", { fg = "#0a0a0a", bg = RED })
  vim.api.nvim_set_hl(0, "Visual", { fg = "#0a0a0a", bg = RED })
  vim.api.nvim_set_hl(0, "VisualNOS", { fg = "#0a0a0a", bg = RED })
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("BloodExtras", { clear = true }),
  callback = function()
    apply()
  end,
})

apply()


-- Unified diff buffers: color the whole line, the +/- marker and the code
-- separately, as on blood-lang.org.
do
  local ns = vim.api.nvim_create_namespace("BloodDiff")
  local add_bg, del_bg = "#1a2016", "#240d10"

  local function rgb(h)
    return tonumber(h:sub(2, 3), 16), tonumber(h:sub(4, 5), 16), tonumber(h:sub(6, 7), 16)
  end
  -- The site renders removed code at 62% opacity.
  local function dim(fg, bg)
    local r1, g1, b1 = rgb(fg)
    local r2, g2, b2 = rgb(bg)
    return string.format("#%02x%02x%02x",
      math.floor(r1 * .62 + r2 * .38 + .5),
      math.floor(g1 * .62 + g2 * .38 + .5),
      math.floor(b1 * .62 + b2 * .38 + .5))
  end

  local tokens = {
    text = "#e3e1dd",
    keyword = "#dc1f3a",
    type = "#a8a195",
    func = "#ffffff",
    literal = "#d1bc8c",
    punct = "#686868",
  }
  local function define()
    for name, color in pairs(tokens) do
      vim.api.nvim_set_hl(0, "BloodDiffAdd_" .. name, { fg = color, bg = add_bg })
      vim.api.nvim_set_hl(0, "BloodDiffDel_" .. name, { fg = dim(color, del_bg), bg = del_bg })
    end
    vim.api.nvim_set_hl(0, "BloodDiffAddMarker", { fg = "#9ccb7e", bg = add_bg })
    vim.api.nvim_set_hl(0, "BloodDiffDelMarker", { fg = "#ff4258", bg = del_bg })
  end
  define()
  local group = vim.api.nvim_create_augroup("BloodDiff", { clear = true })
  vim.api.nvim_create_autocmd("ColorScheme", {
    group = group,
    callback = function() vim.schedule(define) end,
  })

  local keywords = {}
  for w in ([[fn pub let mut const static struct enum impl trait type use mod
    if else match for while loop in return break continue as where async await
    def class import from export function var local end then elseif do
    public private protected void new this self Self true false null nil None
    package interface extends switch case default try catch finally throw
    with yield lambda pass def]]):gmatch("%S+") do
    keywords[w] = true
  end
  local types = {}
  for w in ("u8 u16 u32 u64 u128 usize i8 i16 i32 i64 i128 isize f32 f64 str bool char String int float double"):gmatch("%S+") do
    types[w] = true
  end

  vim.api.nvim_set_decoration_provider(ns, {
    on_win = function(_, _, buf)
      if not vim.api.nvim_buf_is_valid(buf) then return false end
      return vim.bo[buf].filetype == "diff"
    end,
    on_line = function(_, win, buf, row)
      local line = vim.api.nvim_buf_get_lines(buf, row, row + 1, false)[1]
      if not line then return end
      local sign = line:sub(1, 1)
      if sign ~= "+" and sign ~= "-" then return end
      if line:match("^%-%-%- ") or line:match("^%+%+%+ ") then return end
      local added = sign == "+"
      local prefix = added and "BloodDiffAdd_" or "BloodDiffDel_"
      local function mark(s, e, hl)
        vim.api.nvim_buf_set_extmark(buf, ns, row, s - 1, {
          end_col = e, hl_group = hl, ephemeral = true, priority = 200,
        })
      end
      local bg = added and "DiffAdd" or "DiffDelete"
      vim.api.nvim_buf_set_extmark(buf, ns, row, 0, {
        end_row = row + 1, end_col = 0,
        hl_group = bg, hl_eol = true,
        ephemeral = true, priority = 150,
      })
      if row + 1 >= vim.api.nvim_buf_line_count(buf) then
        vim.api.nvim_buf_set_extmark(buf, ns, row, 0, {
          line_hl_group = bg, ephemeral = true, priority = 150,
        })
      end
      mark(1, 1, added and "BloodDiffAddMarker" or "BloodDiffDelMarker")
      local i, n = 2, #line
      while i <= n do
        local s, e, kind = i, i, "text"
        local c = line:sub(i, i)
        local rest = line:sub(i)
        local a, b
        if rest:match("^//") then
          e, kind = n, "punct"
        elseif c == '"' or c == "'" then
          a, b = line:find("^" .. c .. "[^" .. c .. "]*" .. c, i)
          if a then e, kind = b, "literal" else kind = "punct" end
        elseif rest:match("^%d") then
          a, b = line:find("^%w+", i)
          local _, b2 = line:find("^%d+%.%d+", i)
          e, kind = b2 or b, "literal"
        elseif rest:match("^[%a_]") then
          a, b = line:find("^[%w_]+", i)
          e = b
          local word = line:sub(s, e)
          if keywords[word] then kind = "keyword"
          elseif types[word] or (word:match("^%u") and word:match("%l")) then kind = "type"
          elseif line:sub(e + 1):match("^%s*%(") then kind = "func"
          else kind = "text" end
        elseif c:match("%s") then
          kind = "text"
        else
          kind = "punct"
        end
        mark(s, e, prefix .. kind)
        i = e + 1
      end
    end,
  })
end
