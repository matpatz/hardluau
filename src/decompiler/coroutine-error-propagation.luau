-- coroutine-error-propagation.luau
-- Errors raised inside coroutines and propagated through resume. The
-- error path creates branches decompilers often collapse into the success
-- path.

local function risky(n: number)
	return coroutine.create(function()
		if n % 2 == 0 then
			error("even number")
		end
		return n
	end)
end

local co1 = risky(3)
local ok1, val1 = coroutine.resume(co1)
assert(ok1 and val1 == 3, "odd should succeed")

local co2 = risky(4)
local ok2, err2 = coroutine.resume(co2)
assert(not ok2, "even should error")
assert(type(err2) == "string" and string.find(err2, "even number"), "error message should contain 'even number'")

local co3 = risky(5)
local ok3, val3 = coroutine.resume(co3)
assert(ok3 and val3 == 5, "odd should succeed")