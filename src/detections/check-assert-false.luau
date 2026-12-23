-- check-assert-false.luau
-- Checks assert with false values.

local ok, err = pcall(assert, false, "custom failure")
assert(not ok and err == "custom failure", "assert false mismatch")

local ok2, err2 = pcall(assert, false)
assert(not ok2 and type(err2) == "string", "assert false without message mismatch")

print("hooray")