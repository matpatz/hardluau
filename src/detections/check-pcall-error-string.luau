-- check-pcall-error-string.luau
-- Checks pcall with string errors.

local ok, err = pcall(error, "simple error")
assert(not ok and err == "simple error", "pcall string error mismatch")

print("hooray")