-- check-error-level-string-message.luau
-- Checks error with string messages.

local ok, err = pcall(error, "message", 1)
assert(not ok and type(err) == "string", "error level 1 mismatch")

print("hooray")