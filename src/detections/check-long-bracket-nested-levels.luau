-- check-long-bracket-nested-levels.luau
-- Checks nested long bracket levels.

assert([==[a [===[inner]===] b]==] == "a [===[inner]===] b", "nested long bracket mismatch")

print("hooray")