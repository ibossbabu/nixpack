local function ask_number(prompt)
  local n = tonumber(vim.fn.input(prompt))
  if n and n >= 1 and n % 1 == 0 then return n end
end

local function matrix(augmented)
  local rows = ask_number("Rows: ")
  local cols = rows and ask_number("Columns: ")
  if not cols then return end

  local total = augmented and cols + 1 or cols
  local lines = { "$$", "\\begin{bmatrix}" }
  if augmented then
    lines[2] = "\\left[\\begin{array}{" .. string.rep("c", cols) .. "|c}"
  end

  for r = 1, rows do
    local input = vim.fn.input("Row " .. r .. " (" .. total .. " values, space between): ")
    local cells = vim.split(input, "%s+", { trimempty = true })
    for c = 1, total do cells[c] = cells[c] or "0" end
    local row = "    " .. table.concat(cells, " & ", 1, total)
    if r < rows then row = row .. " \\\\" end
    table.insert(lines, row)
  end

  table.insert(lines, augmented and "\\end{array}\\right]" or "\\end{bmatrix}")
  table.insert(lines, "$$")
  vim.api.nvim_put(lines, "l", true, true)
end

vim.api.nvim_buf_create_user_command(0, "Matr", function() matrix(false) end, {})
vim.api.nvim_buf_create_user_command(0, "Aug", function() matrix(true) end, {})
