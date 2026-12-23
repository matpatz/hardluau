-- check-tailcall-depth-medium-recursion.luau
-- Checks medium-depth recursion.

local function descend(n)
    if n == 0 then return 0 end
    return 1 + descend(n - 1)
end
assert(descend(100) == 100, "medium recursion mismatch")

print("hooray")