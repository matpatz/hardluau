-- check-vector-library.luau
-- Tests the Luau vector type's arithmetic and component semantics.

if type(vector) ~= "table" then
    print("not vector runtime")
    return
end

local left = vector.create(3, 4, 12)
local right = vector.create(1, 2, 3)
local sum = left + right

assert(type(sum) == "vector", "vector addition changed the result type")
assert(vector.magnitude(left) == 13, "vector magnitude is incorrect")
assert(vector.dot(left, right) == 47, "vector dot product is incorrect")
assert(vector.cross(left, right).Z == 2, "vector cross product is incorrect")

print("hooray")
