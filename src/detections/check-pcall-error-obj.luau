-- check-pcall-error-obj.luau
-- Checks pcall with error objects.

local errorObject = {message = "structured"}
local ok, err = pcall(error, errorObject)
assert(ok == false and err == errorObject, "error object should pass through")
assert(err.message == "structured", "error object fields should survive")

print("hooray")