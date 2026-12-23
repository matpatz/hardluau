-- check-pcall-error-value.luau
-- Checks pcall error value shapes.

local ok, err = pcall(error, "plain message")
assert(ok == false and err == "plain message", "string error mismatch")

local tableError = {code = 7}
local ok2, err2 = pcall(error, tableError)
assert(ok2 == false and err2 == tableError, "table error should pass through by identity")

local ok3, value = pcall(function() return "fine" end)
assert(ok3 and value == "fine", "successful pcall mismatch")

print("hooray")