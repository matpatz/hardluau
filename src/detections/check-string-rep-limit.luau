-- check-string-rep-limit.luau
-- Checks string.rep size limits and empty-string behavior.

local ok, err = pcall(string.rep, "\0", 2 ^ 30 + 1)
assert(not ok and type(err) == "string" and err:find("resulting string too large", 1, true) ~= nil, "oversized string.rep should fail")

local ok2, empty = pcall(string.rep, "", 2 ^ 30)
assert(ok2 and empty == "", "empty string.rep should succeed")

local ok3, small = pcall(string.rep, "ab", 3)
assert(ok3 and small == "ababab", "string.rep result mismatch")

print("hooray")