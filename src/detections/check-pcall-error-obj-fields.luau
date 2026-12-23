-- check-pcall-error-obj-fields.luau
-- Checks pcall with error object fields.

local errorObj = {code = 1, message = "test"}
local ok, err = pcall(error, errorObj)
assert(not ok and err == errorObj, "error object mismatch")
assert(err.code == 1 and err.message == "test", "error object fields mismatch")

print("hooray")