-- varadic-forwarding.luau
-- Varargs forwarded through select("..") and pcall, then re-packed.
-- Decompilers that model varargs as a fixed register range lose the
-- dynamic count or mis-order the forwarded values.

local function middle(...)
	return select("#", ...), select(2, ...)
end

local function outer(...)
	local ok, count, second = pcall(middle, ...)
	assert(ok, "pcall should succeed")
	return count, second
end

local count, second = outer(10, 20, 30)
assert(count == 3, "count should be 3, got " .. tostring(count))
assert(second == 20, "second should be 20, got " .. tostring(second))

local count0, second0 = outer()
assert(count0 == 0, "empty count should be 0")
assert(second0 == nil, "empty second should be nil")

local count1, second1 = outer(42)
assert(count1 == 1 and second1 == nil, "single arg should pass through")