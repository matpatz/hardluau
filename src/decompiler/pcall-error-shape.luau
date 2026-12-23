-- pcall-error-shape.luau
-- pcall/xpcall with error values of different shapes (string, table, nil)
-- and traceback handlers. The error path creates branches decompilers
-- often collapse into a single generic call.

local function raise(kind)
	if kind == "string" then
		error("boom")
	elseif kind == "table" then
		error({ code = 42 })
	else
		error(nil)
	end
end

local ok1, err1 = pcall(raise, "string")
assert(not ok1, "string error should fail")
assert(type(err1) == "string" and string.find(err1, "boom"), "string error should contain 'boom'")

local ok2, err2 = pcall(raise, "table")
assert(not ok2 and type(err2) == "table" and err2.code == 42, "table error should pass through")

local ok3, err3 = pcall(raise, "nil")
assert(not ok3 and err3 == nil, "nil error should pass through")

local ok4, err4 = pcall(function()
	return "fine"
end)
assert(ok4 and err4 == "fine", "success path should return value")