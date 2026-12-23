-- repeat-until-guard.luau
-- A repeat-until loop whose condition depends on a value mutated inside
-- the body through a metamethod. The exit condition is not a simple
-- comparison of a loop counter, so decompilers mis-recover the loop shape.

local counter = 0
local guarded = setmetatable({}, {
	__index = function(_, key)
		if key == "done" then
			return counter >= 7
		end
		return nil
	end,
})

local collected: { number } = {}
repeat
	counter += 1
	table.insert(collected, counter * 2)
until guarded.done

assert(counter == 7, "counter should be 7, got " .. tostring(counter))
assert(#collected == 7, "collected should have 7 entries")
assert(collected[1] == 2 and collected[7] == 14, "entries should be doubled")