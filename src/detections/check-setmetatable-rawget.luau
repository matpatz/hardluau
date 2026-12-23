-- check-setmetatable-rawget.luau
-- Checks rawget and rawset bypass metamethods.

local proxy = setmetatable({}, {
    __index = function() return "synthetic" end,
})

assert(rawget(proxy, "missing") == nil, "rawget should ignore __index")
assert(proxy["missing"] == "synthetic", "__index should still fire normally")

local target = {}
rawset(target, "key", "value")
assert(target.key == "value", "rawset mismatch")

print("hooray")