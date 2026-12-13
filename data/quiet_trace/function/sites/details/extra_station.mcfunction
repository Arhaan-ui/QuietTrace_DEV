# EXTRA FINISH — NORTH CUT HALT. Repair the platform track into a continuous line and add a live detector bell.
fill ~-11 ~1 ~0 ~11 ~1 ~0 minecraft:rail[shape=east_west]
# The west-end launcher is deliberately unpowered until a rider is seated.
# The lever strongly powers its full-block support; the signal propagates through the three connected powered rails.
setblock ~-12 ~1 ~0 minecraft:polished_deepslate
setblock ~-12 ~2 ~0 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~-11 ~1 ~0 minecraft:powered_rail[shape=east_west,powered=false,waterlogged=false]
setblock ~-10 ~1 ~0 minecraft:powered_rail[shape=east_west,powered=false,waterlogged=false]
setblock ~-9 ~1 ~0 minecraft:powered_rail[shape=east_west,powered=false,waterlogged=false]
setblock ~0 ~1 ~0 minecraft:detector_rail[shape=east_west,powered=false,waterlogged=false]
setblock ~0 ~1 ~1 minecraft:redstone_wire
setblock ~0 ~1 ~2 minecraft:note_block[instrument=bell,note=10,powered=false]
setblock ~1 ~1 ~1 minecraft:redstone_lamp
# Signal gantry, station benches, baggage rack and weathered platform edging.
fill ~-12 ~0 ~-7 ~-12 ~2 ~-7 minecraft:stone_brick_wall
fill ~12 ~0 ~-7 ~12 ~2 ~-7 minecraft:stone_brick_wall
fill ~-12 ~2 ~-7 ~12 ~2 ~-7 minecraft:stripped_dark_oak_log[axis=x]
fill ~-12 ~3 ~-7 ~12 ~3 ~-7 minecraft:dark_oak_fence
setblock ~-12 ~3 ~-7 minecraft:polished_deepslate
setblock ~-12 ~4 ~-7 minecraft:lantern[hanging=false]
setblock ~12 ~3 ~-7 minecraft:polished_deepslate
setblock ~12 ~4 ~-7 minecraft:lantern[hanging=false]
fill ~-10 ~1 ~-5 ~-6 ~1 ~-5 minecraft:spruce_planks
fill ~6 ~1 ~-5 ~10 ~1 ~-5 minecraft:spruce_planks
setblock ~-10 ~2 ~-5 minecraft:oak_fence
setblock ~-6 ~2 ~-5 minecraft:oak_fence
setblock ~6 ~2 ~-5 minecraft:oak_fence
setblock ~10 ~2 ~-5 minecraft:oak_fence
fill ~-9 ~1 ~6 ~-5 ~1 ~6 minecraft:barrel[facing=up]
setblock ~-10 ~1 ~6 minecraft:lantern[hanging=false]
setblock ~-4 ~1 ~6 minecraft:lantern[hanging=false]
fill ~5 ~0 ~6 ~9 ~0 ~6 minecraft:gravel
setblock ~5 ~1 ~6 minecraft:cauldron
setblock ~6 ~1 ~6 minecraft:composter
setblock ~8 ~1 ~6 minecraft:grindstone[facing=west,face=wall]
# The detector rail, dust, bell note block and lamp above form the working station signal.
