-- check-generic-for-nil.luau
-- Checks generic for termination on nil values.

local values = {1, 2, nil, 4}
local seen = 0
for _ in ipairs(values) do
    seen += 1
end
assert(seen == 2, "ipairs should stop at the first nil")

local ok, err = pcall(function()
    for _ in 1 do
    end
end)
assert(not ok and type(err) == "string", "iterating a number should fail")

print("hooray")