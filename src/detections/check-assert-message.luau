-- check-assert-message.luau
-- Checks assert pass-through and failure messages.

assert(assert(true, "custom message") == true, "assert with message mismatch")

local ok, err = pcall(assert, nil, "failure text")
assert(ok == false and err == "failure text", "assert failure message mismatch")

local ok, err = pcall(assert, false)
assert(ok == false and type(err) == "string", "default assert message mismatch")

print("hooray")