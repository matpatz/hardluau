-- check-while-false.luau
-- Checks while loops that never execute.

local ran = false
while false do
    ran = true
end
assert(ran == false, "while false should not run")

local count = 0
while count < 0 do
    count += 1
end
assert(count == 0, "negative-bound while should not run")

print("hooray")