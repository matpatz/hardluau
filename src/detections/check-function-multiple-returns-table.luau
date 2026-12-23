-- check-function-multiple-returns-table.luau
-- Checks multiple returns in table constructors.

local function pair()
    return 1, 2
end

local t = {pair()}
assert(#t == 2, "table constructor should expand multiple returns")
assert(t[1] == 1 and t[2] == 2, "table constructor values mismatch")

print("hooray")