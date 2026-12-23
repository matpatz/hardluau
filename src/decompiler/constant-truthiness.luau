-- constant-truthiness.luau
-- Constructs that are always truthy or always falsy at runtime:
-- `repeat until {}`, `if {} then`, `({})[1]`. A decompiler that folds
-- these into constants loses the original bytecode shape.

-- Empty table is truthy.
local x = 0
repeat
	x += 1
until {}
assert(x == 1, "repeat until {} should run once, got " .. tostring(x))

-- if {} is always taken.
local branch = ""
if {} then
	branch = "true"
else
	branch = "false"
end
assert(branch == "true", "if {} should always be true")

-- ({})[1] is nil (falsy).
local y = ({})[1]
assert(y == nil, "({})[1] should be nil")

-- nil and {} in boolean context.
local z = nil and {}
assert(z == nil, "nil and {} should be nil")

local w = {} and "yes"
assert(w == "yes", "{} and 'yes' should be 'yes'")