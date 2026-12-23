-- const-binding-immutability.luau
-- const bindings prevent reassignment but allow mutation of the value.
-- The decompiler must distinguish const from local and preserve the
-- immutability guarantee.

const x = 42
assert(x == 42, "const x should be 42")

-- const table: binding immutable, contents mutable
const t = { count = 0 }
t.count += 1
assert(t.count == 1, "const table contents should be mutable")

-- const function binding
const f = function()
	return 99
end
assert(f() == 99, "const function should work")

-- Shadowing creates new binding
const y = 1
do
	const y = 2
	assert(y == 2, "inner y should be 2")
end
assert(y == 1, "outer y should still be 1")