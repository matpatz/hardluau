-- check-next-pairs.luau
-- Checks next and pairs iteration behavior.

local single = {only = 1}
local key, value = next(single)
assert(key == "only" and value == 1, "next on single-entry table mismatch")
assert(next(single, key) == nil, "next past the last entry should be nil")

local count = 0
for _ in pairs({a = 1, b = 2, c = 3}) do
    count += 1
end
assert(count == 3, "pairs iteration count mismatch")

print("hooray")