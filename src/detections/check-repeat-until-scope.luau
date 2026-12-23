-- check-repeat-until-scope.luau
-- Checks repeat-until variable scoping.

local captured = nil
do
    local inner = "scoped"
    repeat
        captured = inner
    until true
end
assert(captured == "scoped", "repeat-until scoping mismatch")

print("hooray")