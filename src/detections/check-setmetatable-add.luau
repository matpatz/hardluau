-- check-setmetatable-add.luau
-- Checks __add metamethod dispatch.

local vector = setmetatable({}, {
    __add = function(a, b)
        return "added"
    end,
})

assert(vector + vector == "added", "__add dispatch mismatch")
assert(vector + 1 == "added", "__add should accept any right operand")

print("hooray")