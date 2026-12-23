-- string-format-escapes.luau
-- String escapes and format specifiers that produce identical runtime
-- strings from different bytecode encodings. A decompiler that normalizes
-- escapes will emit different source but must keep behavior identical.

local a = "\104\101\108\108\111"
local b = "hello"
assert(a == b, "decimal escapes should equal literal")

local c = "\x48\x65\x6c\x6c\x6f"
assert(c == "Hello", "hex escapes should equal literal")

local d = string.format("%s-%d-%s", "x", 42, "y")
assert(d == "x-42-y", "format failed, got " .. d)

local e = string.format("%05.2f", 3.14159)
assert(e == "03.14", "format padding failed, got " .. e)

local f = ("a"):rep(3) .. "!"
assert(f == "aaa!", "rep failed")

-- Test string.byte and string.char round-trip.
local g = string.char(string.byte("A"))
assert(g == "A", "byte/char round-trip failed")

-- Test escape sequences in different contexts.
local h = "\t\n"
assert(#h == 2, "tab and newline should be 2 chars")