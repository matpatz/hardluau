-- check-error-level-string.luau
-- Checks error with string messages at different levels.

local ok, err = pcall(error, "message", 1)
assert(not ok and type(err) == "string", "error level 1 mismatch")

local ok, err = pcall(error, "message", 2)
assert(not ok and type(err) == "string" and err:find("message", 1, true) ~= nil, "error level 2 mismatch")

print("hooray")