-- check-coroutine-error.luau
-- Checks coroutine.resume error propagation.

local co = coroutine.create(function()
    error("boom")
end)

local ok, err = coroutine.resume(co)
assert(ok == false, "resume should report failure")
assert(type(err) == "string" and err:find("boom", 1, true) ~= nil, "error message mismatch")
assert(coroutine.status(co) == "dead", "errored coroutine should be dead")

print("hooray")