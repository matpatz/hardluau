-- check-repeat-until-scope-inner-variable.luau
-- Checks repeat-until with inner scope.

local captured = nil
do
    local inner = "test"
    repeat
        captured = inner
    until true
end
assert(captured == "test", "repeat-until scope mismatch")

print("hooray")