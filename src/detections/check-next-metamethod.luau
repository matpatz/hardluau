-- check-next-metamethod.luau
-- Checks that next traverses raw storage, not __index-synthesized values.

local child = setmetatable({visible = 1}, {
    __index = {hidden = 2},
})

assert(next(child, nil) == "visible", "next should start on raw storage")
assert(next(child, "visible") == nil, "next exposed a synthesized __index key")
assert(child.hidden == 2, "__index lookup is broken")

print("hooray")
