-- metamethod-arithmetic.luau
-- Arithmetic performed entirely through __add/__sub/__mul metamethods on
-- tables. The bytecode contains no plain arithmetic on these values, so
-- decompilers that expect numeric opcodes mis-recover the operations.

local Vector = {}
Vector.__index = Vector

function Vector.new(x, y)
	return setmetatable({ x = x, y = y }, Vector)
end

function Vector.__add(a, b)
	return Vector.new(a.x + b.x, a.y + b.y)
end

function Vector.__sub(a, b)
	return Vector.new(a.x - b.x, a.y - b.y)
end

function Vector.__mul(a, b)
	return Vector.new(a.x * b.x, a.y * b.y)
end

function Vector.__eq(a, b)
	return a.x == b.x and a.y == b.y
end

local a = Vector.new(1, 2)
local b = Vector.new(3, 4)

local sum = a + b
assert(sum.x == 4 and sum.y == 6, "add failed")

local diff = b - a
assert(diff.x == 2 and diff.y == 2, "sub failed")

local prod = a * b
assert(prod.x == 3 and prod.y == 8, "mul failed")

assert(a + b == b + a, "addition should commute")