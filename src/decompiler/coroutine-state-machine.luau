-- coroutine-state-machine.luau
-- A generator-style coroutine that yields mid-expression and resumes with
-- values. The interleaved yield/resume points create a control-flow graph
-- that looks like a state machine; naive decompilers flatten it into the
-- wrong order or drop the resume values.

local function producer(limit: number)
	return coroutine.create(function()
		local sum = 0
		for i = 1, limit do
			sum += i
			-- Yield the running sum, then consume whatever the consumer
			-- sends back on resume.
			local echoed = coroutine.yield(sum)
			if echoed then
				sum += echoed
			end
		end
		return sum
	end)
end

local co = producer(5)
local seen: { number } = {}
local ok, value = coroutine.resume(co)
assert(ok, "first resume should succeed")

while coroutine.status(co) ~= "dead" do
	table.insert(seen, value)
	-- Feed a constant back; the final sum depends on these echoes.
	local ok2, nextValue = coroutine.resume(co, 10)
	assert(ok2, "resume should succeed")
	value = nextValue
end

-- The final resume returns the loop's accumulated sum:
-- 1+2+3+4+5 plus ten echoes of 10 for each of the first five yields.
assert(value == 65, "final sum should be 65, got " .. tostring(value))
assert(#seen == 5, "expected 5 yields, got " .. tostring(#seen))
assert(seen[1] == 1 and seen[2] == 13 and seen[3] == 26 and seen[4] == 40, "yields should be running sums plus echoes")