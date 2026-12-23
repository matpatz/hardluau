-- error-handler-xpcall.luau
-- xpcall with traceback handlers and error objects. The error path with
-- handler invocation is easy to mis-recover.

local function handler(err)
	return "handled: " .. tostring(err)
end

local function raiseError(msg)
	error(msg)
end

local ok1, result1 = xpcall(raiseError, handler, "test error")
assert(not ok1, "xpcall should fail")
assert(type(result1) == "string" and string.find(result1, "handled:"), "handler should process error")

local ok2, result2 = xpcall(function()
	return "success"
end, handler)
assert(ok2 and result2 == "success", "xpcall success path failed")

local ok3, result3 = xpcall(function()
	error({ code = 500 })
end, function(err)
	return type(err) == "table" and err.code or 0
end)
assert(not ok3 and result3 == 500, "xpcall with table error failed")