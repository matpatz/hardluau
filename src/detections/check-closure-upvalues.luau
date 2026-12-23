-- check-closure-upvalues.luau
-- Checks closure upvalue capture behavior.

local function counter()
    local count = 0
    return function()
        count += 1
        return count
    end
end

local first = counter()
local second = counter()
assert(first() == 1 and first() == 2, "upvalue should persist across calls")
assert(second() == 1, "separate closures should have separate upvalues")

print("hooray")