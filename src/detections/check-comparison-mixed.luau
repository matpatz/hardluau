-- check-comparison-mixed.luau
-- Checks mixed-type comparison failures.

local ok, err = pcall(function() return "a" < 1 end)
assert(not ok and type(err) == "string", "string-number comparison should fail")

local ok2, err2 = pcall(function() return {} < {} end)
assert(not ok2 and type(err2) == "string", "table comparison should fail")

print("hooray")