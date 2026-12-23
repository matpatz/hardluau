-- check-function-multiple-returns-table-expand-values.luau
-- Checks multiple returns in table constructors.

local function pair() return 1, 2 end
local t = {pair()}
assert(#t == 2 and t[1] == 1 and t[2] == 2, "table constructor mismatch")

print("hooray")