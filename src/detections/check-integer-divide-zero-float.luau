-- check-integer-divide-zero-float.luau
-- Checks integer division by zero float.

local ok, result = pcall(function() return 1 // 0.5 end)
assert(ok and result == 2, "integer division by float mismatch")

print("hooray")