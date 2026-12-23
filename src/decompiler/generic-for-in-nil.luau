-- generic-for-in-nil.luau
-- Generic for-loops over iterators that return nil mid-iteration and
-- over empty iterators. The loop-exit path through a nil first value is
-- a branch decompilers often drop.

local function alternating(n: number)
	local i = 0
	return function()
		i += 1
		if i > n then
			return nil
		end
		return i
	end
end

local odds: { number } = {}
for v in alternating(10) do
	table.insert(odds, v)
end
assert(#odds == 10, "expected 10 values, got " .. tostring(#odds))
assert(odds[1] == 1 and odds[10] == 10, "values should be 1..10")

local emptyCount = 0
for _ in alternating(0) do
	emptyCount += 1
end
assert(emptyCount == 0, "empty iterator should yield nothing")