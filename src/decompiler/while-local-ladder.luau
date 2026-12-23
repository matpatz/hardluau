-- while-local-ladder.luau
-- A loop whose condition re-declares a binding each trip, combined with
-- `continue` and a nested loop. The per-trip binding creates a fresh
-- variable per iteration, which decompilers tend to merge into one slot.

local seen: { number } = {}

local function ladder(n: number)
	local i = 0
	local step = i + 1
	while step do
		i = step
		if step > n then
			break
		end
		if step % 2 == 0 then
			step = i + 1
			continue
		end
		table.insert(seen, step)
		step = i + 1
	end
	return i
end

local final = ladder(9)
assert(final == 10, "ladder should stop at 10, got " .. tostring(final))
assert(#seen == 5, "expected 5 odd steps, got " .. tostring(#seen))
assert(seen[1] == 1 and seen[5] == 9, "odd steps should be 1..9")