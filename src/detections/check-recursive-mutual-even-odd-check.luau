-- check-recursive-mutual-even-odd-check.luau
-- Checks mutually recursive functions.

local function isEven(n)
    if n == 0 then return true end
    return isOdd(n - 1)
end
function isOdd(n)
    if n == 0 then return false end
    return isEven(n - 1)
end
assert(isEven(4) == true and isOdd(3) == true, "mutual recursion mismatch")

print("hooray")