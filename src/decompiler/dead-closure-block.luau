-- dead-closure-block.luau
-- A do-end block containing a local and a closure that is never called.
-- The decompiler must preserve the dead code and the scoping, not
-- inline or eliminate it.

do
	local v1 = 0
	local fn = function()
		v1 = 1
	end
	-- fn is never called; v1 stays 0.
	assert(v1 == 0, "v1 should be 0 inside block")
end

-- v1 is out of scope here; this just verifies the block didn't leak.
local v1 = 99
assert(v1 == 99, "outer v1 should be unaffected")

-- A closure that IS called.
local counter = 0
local increment = function()
	counter += 1
end
increment()
increment()
assert(counter == 2, "counter should be 2")