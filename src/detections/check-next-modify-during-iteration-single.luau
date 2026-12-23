-- check-next-modify-during-iteration-single.luau
-- Checks next during iteration with modifications.

local t = {a = 1}
local count = 0
for key in next, t do
    count += 1
    if key == "a" then
        t.b = 2
    end
end
assert(count >= 1, "next iteration count mismatch")

print("hooray")