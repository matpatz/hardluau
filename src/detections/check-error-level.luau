-- check-error-level.luau
-- Checks error levels and message tables.

local ok, err = pcall(error, {code = 1}, 2)
assert(ok == false and type(err) == "table" and err.code == 1, "error level 2 should preserve the value")

local ok2, err2 = pcall(error, "level 0", 0)
assert(ok2 == false and err2 == "level 0", "error level 0 mismatch")

print("hooray")