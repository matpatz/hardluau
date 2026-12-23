-- check-repeat-until.luau
-- Checks repeat-until loop behavior.

local count = 0
repeat
    count += 1
until count >= 3
assert(count == 3, "repeat-until count mismatch")

local outer = 0
repeat
    local inner = 0
    repeat
        inner += 1
    until inner >= 2
    outer += 1
until outer >= 2
assert(outer == 2, "nested repeat-until mismatch")

print("hooray")