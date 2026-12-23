-- check-function-arity.luau
-- Checks function parameter count behavior.

local function one(a)
    return a
end

assert(one(1) == 1, "function call mismatch")
assert(one(1, 2) == 1, "extra arguments should be ignored")

local function none()
    return "no params"
end
assert(none() == "no params", "zero-parameter call mismatch")

print("hooray")