-- check-rawlen.luau
-- Checks rawlen behavior on tables and metamethods.

local plain = {1, 2, 3}
assert(rawlen(plain) == 3, "rawlen on plain table mismatch")

local withLen = setmetatable({}, {__len = function() return 42 end})
assert(rawlen(withLen) == 0, "rawlen should ignore __len")
assert(#withLen == 42, "__len should still fire")

print("hooray")