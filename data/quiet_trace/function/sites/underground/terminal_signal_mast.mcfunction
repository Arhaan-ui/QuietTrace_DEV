
# Surface return marker: a tall, four-buttressed signal mast above the underground lift exit.
fill ~-4 ~-1 ~-50 ~4 ~-1 ~-42 minecraft:polished_deepslate
fill ~-1 ~0 ~-48 ~1 ~20 ~-46 minecraft:deepslate_bricks
fill ~-4 ~0 ~-49 ~-4 ~17 ~-49 minecraft:polished_blackstone_bricks
fill ~4 ~0 ~-49 ~4 ~17 ~-49 minecraft:polished_blackstone_bricks
fill ~-4 ~17 ~-49 ~4 ~17 ~-45 minecraft:cut_copper
fill ~-4 ~12 ~-47 ~4 ~12 ~-47 minecraft:dark_oak_log[axis=x]
setblock ~0 ~21 ~-47 minecraft:lightning_rod[facing=up,waterlogged=false]
setblock ~-3 ~0 ~-47 minecraft:polished_blackstone_bricks
setblock ~-3 ~1 ~-47 minecraft:lantern[hanging=false]
setblock ~3 ~0 ~-47 minecraft:polished_blackstone_bricks
setblock ~3 ~1 ~-47 minecraft:lantern[hanging=false]
setblock ~0 ~11 ~-47 minecraft:lantern[hanging=true]
# Surface rail platform: a single supported east-west track continues through the terminal.
fill ~-48 ~-1 ~-3 ~48 ~-1 ~3 minecraft:polished_deepslate
fill ~-48 ~0 ~-2 ~48 ~3 ~2 minecraft:air
fill ~-48 ~0 ~0 ~48 ~0 ~0 minecraft:rail[shape=east_west]
fill ~-48 ~0 ~-3 ~48 ~3 ~-3 minecraft:deepslate_bricks
fill ~-48 ~0 ~3 ~48 ~3 ~3 minecraft:deepslate_bricks
# The lift opens on a side siding at x=12,z=-9. It turns into the central line at x=12,z=0.
fill ~9 ~-1 ~-12 ~15 ~-1 ~-1 minecraft:polished_deepslate
fill ~11 ~-1 ~-9 ~13 ~-1 ~-1 minecraft:polished_andesite
# The lift opens onto a short stone landing; players walk to the uninterrupted east-west through-line.
setblock ~10 ~0 ~-11 minecraft:polished_blackstone_bricks
setblock ~10 ~1 ~-11 minecraft:lantern[hanging=false]
fill ~9 ~-1 ~-18 ~15 ~-1 ~-4 minecraft:polished_deepslate
execute if block ~11 ~0 ~-18 minecraft:iron_trapdoor run setblock ~11 ~-1 ~-18 minecraft:ladder[facing=south]
fill ~11 ~0 ~-17 ~13 ~1 ~-4 minecraft:air
fill ~11 ~0 ~-3 ~13 ~2 ~-3 minecraft:air
summon minecraft:marker ~ ~ ~ {Tags:["qt_surface_return"]}
