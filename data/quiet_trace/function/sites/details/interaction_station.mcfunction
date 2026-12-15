# NORTH CUT PLATFORM — the rider-operated release lever powers the first three connected tiles.
# Keep the rail unpowered during loading so the cart remains still until the rider is aboard.
setblock ~-11 ~0 ~0 minecraft:polished_andesite
setblock ~-11 ~1 ~0 minecraft:powered_rail[shape=east_west,powered=false,waterlogged=false]

# Keep the covered track clear and stop the trolley on a dead shoe before the east buffer.
fill ~-11 ~2 ~0 ~11 ~3 ~0 minecraft:air
setblock ~12 ~1 ~0 minecraft:polished_deepslate
setblock ~11 ~1 ~0 minecraft:powered_rail[shape=east_west,powered=false]
setblock ~10 ~1 ~0 minecraft:powered_rail[shape=east_west,powered=false]
