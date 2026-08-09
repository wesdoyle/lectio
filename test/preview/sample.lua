-- Reading list manager: a small sample for previewing lectio.
local M = {}

---@class Book
---@field title string
---@field pages number
---@field finished boolean

local DEFAULT_SHELF = "nightstand"

---Add a book to a shelf, creating the shelf if needed.
---@param shelves table<string, Book[]>
---@param book Book
---@param shelf string|nil
function M.add(shelves, book, shelf)
  shelf = shelf or DEFAULT_SHELF
  if not shelves[shelf] then
    shelves[shelf] = {}
  end
  table.insert(shelves[shelf], book)
  return #shelves[shelf]
end

---Total pages left across every shelf.
function M.pages_remaining(shelves)
  local total = 0
  for _, books in pairs(shelves) do
    for _, book in ipairs(books) do
      if not book.finished then
        total = total + book.pages
      end
    end
  end
  return total
end

-- TODO: persist shelves to disk
return M
