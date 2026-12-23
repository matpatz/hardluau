-- check-tailcall-depth.luau
-- Checks deep recursion limits.

local function descend(n)
    if n == 0 then
        return 0
    end
    return 1 + descend(n - 1)
end

assert(descend(500) == 500, "deep recursion mismatch")

print("hooray")