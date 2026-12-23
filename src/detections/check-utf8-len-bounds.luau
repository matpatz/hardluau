-- check-utf8-len-bounds.luau
-- Checks utf8.len position validation.

assert(utf8.len("abc") == 3, "utf8.len basic count mismatch")

local ok, err = pcall(utf8.len, "abc", 0, -math.huge)
assert(not ok and type(err) == "string" and err:find("initial position out of string", 1, true) ~= nil, "utf8.len initial position error mismatch")

local ok2, err2 = pcall(utf8.len, "abc", 1, 10)
assert(not ok2 and type(err2) == "string" and err2:find("final position out of string", 1, true) ~= nil, "utf8.len final position error mismatch")

print("hooray")