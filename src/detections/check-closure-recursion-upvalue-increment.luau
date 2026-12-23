-- check-closure-recursion-upvalue-increment.luau
-- Checks recursive closures with upvalues.

local function makeCounter()
    local count = 0
    return function()
        count += 1
        return count
    end
end
local counter = makeCounter()
assert(counter() == 1 and counter() == 2, "closure counter mismatch")

print("hooray")