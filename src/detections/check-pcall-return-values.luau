-- check-pcall-return-values.luau
-- Checks pcall return value shapes.

local ok, a, b = pcall(function() return 1, 2 end)
assert(ok and a == 1 and b == 2, "pcall multiple returns mismatch")

local ok2 = pcall(function() end)
assert(ok2 == true, "pcall with no returns mismatch")

print("hooray")