-- check-integer-divide-zero.luau
-- Checks integer division by zero behavior.

local ok, result = pcall(function()
    return 1 // 0
end)
assert(ok and result == math.huge, "integer division by zero should be inf")

local ok2, result = pcall(function()
    return 1 // 0.5
end)
assert(ok2 and result == 2, "integer division by float mismatch")

print("hooray")