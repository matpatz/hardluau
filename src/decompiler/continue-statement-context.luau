-- continue-statement-context.luau
-- continue as a context-sensitive keyword. The decompiler must preserve
-- the continue semantics and not convert to nested if/else.

local collected: { number } = {}
for i = 1, 10 do
	if i % 2 == 0 then
		continue
	end
	table.insert(collected, i)
end

assert(#collected == 5, "should collect 5 odd numbers, got " .. tostring(#collected))
assert(collected[1] == 1 and collected[5] == 9, "should be 1,3,5,7,9")

-- continue in while loop
local j = 0
local sum = 0
while j < 10 do
	j += 1
	if j % 3 ~= 0 then
		continue
	end
	sum += j
end

assert(sum == 18, "sum of multiples of 3 should be 18, got " .. tostring(sum))

-- continue as identifier (not keyword) in assignment
local continue = 5
assert(continue == 5, "continue as identifier should work")