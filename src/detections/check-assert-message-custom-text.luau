-- check-assert-message-custom-text.luau
-- Checks assert with custom messages.

local ok, err = pcall(assert, nil, "custom message")
assert(not ok and err == "custom message", "assert custom message mismatch")

print("hooray")