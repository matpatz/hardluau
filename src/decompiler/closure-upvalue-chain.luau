-- closure-upvalue-chain.luau
-- A chain of closures each capturing the previous one's upvalue, with the
-- captured variable reassigned after capture. Decompilers that flatten
-- upvalues into locals lose the aliasing between old and new bindings.

local function makeChain()
	local value = 1
	local first = function()
		return value
	end
	value = 2
	local second = function()
		return value
	end
	value = 3
	-- All three closures share the same upvalue slot.
	local third = function()
		return value
	end
	return first, second, third
end

local a, b, c = makeChain()
assert(a() == 3, "first should see final value 3")
assert(b() == 3, "second should see final value 3")
assert(c() == 3, "third should see final value 3")

-- Separate chain: each closure captures a distinct value.
local function makeDistinct()
	local closures = {}
	for i = 1, 5 do
		closures[i] = function()
			return i
		end
	end
	return closures
end

local distinct = makeDistinct()
for i = 1, 5 do
	assert(distinct[i]() == i, "closure " .. i .. " should capture " .. i)
end