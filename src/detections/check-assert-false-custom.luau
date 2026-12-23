-- check-assert-false-custom.luau
-- Checks assert with false and custom message.

local ok, err = pcall(assert, false, "custom failure")
assert(not ok and err == "custom failure", "assert false custom mismatch")

print("hooray")