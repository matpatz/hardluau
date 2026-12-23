-- check-numeric-for-edge.luau
-- Checks numeric for loop edge behavior.

local sum = 0
for i = 1, 0, -1 do
    sum += i
end
assert(sum == 1, "descending loop mismatch")

local count = 0
for i = 1, 3 do
    count += 1
end
assert(count == 3, "ascending loop count mismatch")

local stepped = 0
for i = 0, 10, 3 do
    stepped += 1
end
assert(stepped == 4, "stepped loop count mismatch")

print("hooray")