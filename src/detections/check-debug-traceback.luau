-- check-debug-traceback.luau
-- Checks debug.traceback output shape.

local traceback = debug.traceback()
assert(type(traceback) == "string", "debug.traceback should return a string")
assert(#traceback > 0, "debug.traceback should not be empty")

local ok, err = pcall(function()
    error("traced")
end)
local withMessage = debug.traceback(err)
assert(type(withMessage) == "string" and withMessage:find("traced", 1, true) ~= nil, "traceback should include the error message")

print("hooray")