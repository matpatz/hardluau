-- check-setmetatable-concat.luau
-- Checks __concat metamethod dispatch.

local label = setmetatable({}, {
    __concat = function(a, b)
        return "concatenated"
    end,
})

assert(label .. "x" == "concatenated", "__concat dispatch mismatch")
assert("x" .. label == "concatenated", "__concat right operand mismatch")

print("hooray")