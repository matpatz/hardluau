-- check-error-level-table-message.luau
-- Checks error with table messages.

local errorTable = {code = 42}
local ok, err = pcall(error, errorTable, 2)
assert(not ok and err == errorTable, "error table mismatch")

print("hooray")