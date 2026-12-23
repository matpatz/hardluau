-- check-pcall-error-string-simple.luau
-- Checks pcall with simple string errors.

local ok, err = pcall(error, "simple error")
assert(not ok and err == "simple error", "pcall string error mismatch")

print("hooray")