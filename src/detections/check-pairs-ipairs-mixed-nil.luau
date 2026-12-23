-- check-pairs-ipairs-mixed-nil.luau
-- Checks ipairs on tables with nil holes.

local array = {1, 2, nil, 4}
local count = 0
for _ in ipairs(array) do
    count += 1
end
assert(count == 2, "ipairs should stop at first nil")

print("hooray")