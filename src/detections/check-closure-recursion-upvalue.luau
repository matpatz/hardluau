-- check-closure-recursion-upvalue.luau
-- Checks recursive closures with upvalues.

local function makeCounter()
    local count = 0
    local function increment()
        count += 1
        return count
    end
    return increment
end

local counter = makeCounter()
assert(counter() == 1, "closure counter mismatch")
assert(counter() == 2, "closure counter persistence mismatch")

print("hooray")