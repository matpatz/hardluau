-- check-function-multiple-returns-table-expand.luau
-- Checks multiple returns in table constructors.

local function pair() return 1, 2 end
local t = {pair()}
assert(#t == 2, "table constructor should expand multiple returns")

print("hooray")