-- check-error-level-zero.luau
-- Checks error with level 0.

local ok, err = pcall(error, "message", 0)
assert(not ok and err == "message", "error level 0 mismatch")

print("hooray")