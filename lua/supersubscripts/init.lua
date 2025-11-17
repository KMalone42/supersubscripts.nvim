-- ~/Development/macronize.nvim/lua/macronize/init.lua
local M = {}

-- macronize the next key pressed
function M.macronize_next_key()
  local k = vim.fn.getcharstr()
  return k .. "\u{0304}"
end

-- precomposed superscripts
local superscript_precomposed = {
  ["0"] = "⁰", ["1"] = "¹", ["2"] = "²", ["3"] = "³", ["4"] = "⁴", ["5"] = "⁵",
  ["6"] = "⁶", ["7"] = "⁷", ["8"] = "⁸", ["9"] = "⁹",
  ["+"] = "⁺", ["-"] = "⁻",
  ["n"] = "ⁿ", ["a"] = "ᵃ", ["x"] = "ˣ", ["y"] = "ʸ", ["z"] = "ᶻ",
}

function M.exponent_next_num()
  local k = vim.fn.getcharstr()
  return superscript_precomposed[k]
end

-- optional setup for keymaps etc.
function M.setup(opts)
  opts = opts or {}

  if opts.mappings ~= false then
    vim.keymap.set("i", "<C-g>-", M.macronize_next_key, {
      expr = true,
      desc = "Insert next key with macron",
    })

    vim.keymap.set("i", "<C-g>^", M.exponent_next_num, {
      expr = true,
      desc = "Insert next key as exponent",
    })
  end
end

return M
