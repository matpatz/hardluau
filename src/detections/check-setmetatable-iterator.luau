-- check-setmetatable-iterator.luau
-- Checks __call-based iterator metamethods.

local counter = setmetatable({}, {
    __call = function(_, limit)
        local current = 0
        return function()
            current += 1
            if current > limit then
                return nil
            end
            return current
        end
    end,
})

local total = 0
for value in counter(3) do
    total += value
end
assert(total == 6, "iterator metamethod mismatch")

print("hooray")