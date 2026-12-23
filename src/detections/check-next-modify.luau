-- check-next-modify.luau
-- Checks next behavior during iteration.

local t = {a = 1, b = 2}
local count = 0
for key, value in next, t do
    count += 1
    if key == "a" then
        t.c = 3
    end
end
assert(count >= 2, "next iteration count mismatch")

print("hooray")