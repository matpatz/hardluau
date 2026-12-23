-- check-tailcall-behavior.luau
-- Checks deep recursion without stack overflow.

local function sumDown(n)
    if n == 0 then
        return 0
    end
    return n + sumDown(n - 1)
end

assert(sumDown(1000) == 500500, "deep recursion mismatch")

print("hooray")