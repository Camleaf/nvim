--[[
-- My file for terminal-related shortcuts
--]]

local module = {}

-- Find terminal number n and toggle it
local function toggle(n)
  for _, term in ipairs(Snacks.terminal.list()) do
    local info = vim.b[term.buf].snacks_terminal
    if info.id == n and info.cmd == nil then
      term:toggle()
      return
    end
  end
  Snacks.terminal.open(nil, { count = n, win = { height = 12, keys={term_normal = false} } })
end

function module.load()
  vim.keymap.set({ "n"}, "<C-t>", function()
    toggle(vim.v.count1)
  end, { desc = "Toggle terminal" })

end

return module
