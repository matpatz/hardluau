-- check-error-level-table.luau
-- Checks error with table messages.

local errorTable = {code = 42, message = "test"}
local ok, err = pcall(error, errorTable, 2)
assert(not ok and err == errorTable, "error table mismatch")
assert(err.code == 42, "error table fields mismatch")

print("hooray")