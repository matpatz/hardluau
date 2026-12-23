-- check-recursive-mutual.luau
-- Checks mutually recursive functions.

local function isEven(n)
    if n == 0 then
        return true
    end
    return isOdd(n - 1)
end

function isOdd(n)
    if n == 0 then
        return false
    end
    return isEven(n - 1)
end

assert(isEven(10) == true, "isEven mismatch")
assert(isOdd(7) == true, "isOdd mismatch")

print("hooray")