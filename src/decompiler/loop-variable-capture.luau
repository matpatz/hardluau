-- loop-variable-capture.luau
-- Closures created inside a loop each capture the loop variable. The
-- decompiler must preserve per-iteration capture semantics, not collapse
-- all closures into one that sees the final value.

local closures: { () -> number } = {}
for i = 1, 5 do
	closures[i] = function()
		return i
	end
end

-- In Luau, each closure captures the loop variable by reference,
-- so all see the final value (5) unless the language copies.
-- Luau DOES copy loop variables per iteration, so each returns its own i.
for i = 1, 5 do
	assert(closures[i]() == i, "closure " .. i .. " should see its own loop value")
end