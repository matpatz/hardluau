-- check-recursive-function.luau
-- Checks recursive function behavior.

local function factorial(n)
    if n <= 1 then
        return 1
    end
    return n * factorial(n - 1)
end

assert(factorial(5) == 120, "factorial mismatch")
assert(factorial(0) == 1, "factorial base case mismatch")

print("hooray")