-- check-collectgarbage-step.luau
-- Checks collectgarbage count and collect behavior.

if type(collectgarbage) ~= "function" then
    print("no collectgarbage")
    return
end

collectgarbage("collect")
local count = collectgarbage("count")
assert(type(count) == "number" and count >= 0, "collectgarbage count mismatch")

print("hooray")