# Restore the authored north-side ladder after detail passes overwrite it.
# It remains a second way up and down, separate from the main stair.
fill ~0 ~1 ~-2 ~0 ~16 ~-2 minecraft:ladder[facing=south]

# Braced east-side service frame. The posts carry landings and guardrails.
fill ~4 ~0 ~-1 ~4 ~12 ~1 minecraft:stripped_spruce_log[axis=y]
fill ~4 ~4 ~-1 ~4 ~4 ~1 minecraft:spruce_planks
fill ~4 ~8 ~-1 ~4 ~8 ~1 minecraft:spruce_planks
fill ~4 ~12 ~-1 ~4 ~12 ~1 minecraft:spruce_planks
fill ~4 ~5 ~0 ~4 ~5 ~1 minecraft:spruce_fence
fill ~4 ~13 ~-1 ~4 ~13 ~1 minecraft:spruce_fence

# Flight 1: ground to the first landing, rising east.
setblock ~0 ~1 ~1 minecraft:stripped_spruce_log[axis=y]
setblock ~1 ~2 ~1 minecraft:stripped_spruce_log[axis=y]
setblock ~2 ~3 ~1 minecraft:stripped_spruce_log[axis=y]
setblock ~-1 ~2 ~1 minecraft:air
fill ~0 ~3 ~1 ~0 ~4 ~1 minecraft:air
fill ~1 ~4 ~1 ~1 ~5 ~1 minecraft:air
fill ~2 ~5 ~1 ~2 ~6 ~1 minecraft:air
setblock ~-1 ~1 ~1 minecraft:spruce_stairs[facing=east,half=bottom,shape=straight,waterlogged=false]
setblock ~0 ~2 ~1 minecraft:spruce_stairs[facing=east,half=bottom,shape=straight,waterlogged=false]
setblock ~1 ~3 ~1 minecraft:spruce_stairs[facing=east,half=bottom,shape=straight,waterlogged=false]
setblock ~2 ~4 ~1 minecraft:spruce_stairs[facing=east,half=bottom,shape=straight,waterlogged=false]
setblock ~0 ~4 ~0 minecraft:spruce_fence
setblock ~2 ~5 ~1 minecraft:air
setblock ~-1 ~3 ~1 minecraft:air

# Flight 2: a separate floor pad leads west to the middle landing.
setblock ~0 ~5 ~0 minecraft:stripped_spruce_log[axis=y]
setblock ~-1 ~6 ~0 minecraft:stripped_spruce_log[axis=y]
setblock ~-2 ~7 ~0 minecraft:stripped_spruce_log[axis=y]
fill ~1 ~6 ~0 ~1 ~7 ~0 minecraft:air
fill ~0 ~7 ~0 ~0 ~8 ~0 minecraft:air
fill ~-1 ~8 ~0 ~-1 ~9 ~0 minecraft:air
fill ~-2 ~9 ~0 ~-2 ~10 ~0 minecraft:air
setblock ~1 ~5 ~0 minecraft:spruce_stairs[facing=west,half=bottom,shape=straight,waterlogged=false]
setblock ~0 ~6 ~0 minecraft:spruce_stairs[facing=west,half=bottom,shape=straight,waterlogged=false]
setblock ~-1 ~7 ~0 minecraft:spruce_stairs[facing=west,half=bottom,shape=straight,waterlogged=false]
setblock ~-2 ~8 ~0 minecraft:spruce_stairs[facing=west,half=bottom,shape=straight,waterlogged=false]
# Guard the two stairwell cuts without blocking the next flight's landing.
fill ~0 ~8 ~-1 ~1 ~8 ~-1 minecraft:spruce_fence
fill ~0 ~8 ~1 ~1 ~8 ~1 minecraft:spruce_fence

# Flight 3: the middle landing turns east toward the upper platform.
setblock ~0 ~9 ~1 minecraft:stripped_spruce_log[axis=y]
setblock ~1 ~10 ~1 minecraft:stripped_spruce_log[axis=y]
setblock ~2 ~11 ~1 minecraft:stripped_spruce_log[axis=y]
fill ~-1 ~10 ~1 ~-1 ~11 ~1 minecraft:air
fill ~0 ~11 ~1 ~0 ~12 ~1 minecraft:air
fill ~1 ~12 ~1 ~1 ~13 ~1 minecraft:air
fill ~2 ~13 ~1 ~2 ~14 ~1 minecraft:air
setblock ~-1 ~9 ~1 minecraft:spruce_stairs[facing=east,half=bottom,shape=straight,waterlogged=false]
setblock ~0 ~10 ~1 minecraft:spruce_stairs[facing=east,half=bottom,shape=straight,waterlogged=false]
setblock ~1 ~11 ~1 minecraft:spruce_stairs[facing=east,half=bottom,shape=straight,waterlogged=false]
setblock ~2 ~12 ~1 minecraft:spruce_stairs[facing=east,half=bottom,shape=straight,waterlogged=false]
setblock ~2 ~13 ~1 minecraft:air
setblock ~2 ~13 ~0 minecraft:air
setblock ~0 ~12 ~0 minecraft:spruce_fence

# Flight 4: the crown stair turns north so both signal lamps and the relay key
# retain their authored positions and clear approach space.
setblock ~0 ~13 ~0 minecraft:stripped_spruce_log[axis=y]
setblock ~0 ~14 ~-1 minecraft:stripped_spruce_log[axis=y]
setblock ~-1 ~15 ~-1 minecraft:stripped_spruce_log[axis=y]
fill ~1 ~14 ~0 ~1 ~15 ~0 minecraft:air
fill ~0 ~15 ~0 ~0 ~16 ~0 minecraft:air
fill ~0 ~16 ~-1 ~0 ~17 ~-1 minecraft:air
fill ~-1 ~17 ~-1 ~-1 ~18 ~-1 minecraft:air
setblock ~1 ~13 ~0 minecraft:spruce_stairs[facing=west,half=bottom,shape=straight,waterlogged=false]
setblock ~0 ~14 ~0 minecraft:spruce_stairs[facing=west,half=bottom,shape=straight,waterlogged=false]
setblock ~0 ~15 ~-1 minecraft:spruce_stairs[facing=north,half=bottom,shape=straight,waterlogged=false]
setblock ~-1 ~16 ~-1 minecraft:spruce_stairs[facing=west,half=bottom,shape=straight,waterlogged=false]
setblock ~2 ~16 ~-1 minecraft:spruce_fence
setblock ~1 ~16 ~1 minecraft:spruce_fence
