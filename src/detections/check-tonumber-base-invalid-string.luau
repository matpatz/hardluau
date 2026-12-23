-- check-tonumber-base-invalid-string.luau
-- Checks tonumber with invalid bases.

local ok, err = pcall(tonumber, "abc", 2)
assert(ok and err == nil, "tonumber invalid base 2 should be nil")

print("hooray")