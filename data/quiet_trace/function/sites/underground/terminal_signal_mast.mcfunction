# Surface handoff. Leave the hatch, top ladder and backing at X=11, Z=-18 intact.
fill ~-48 ~-2 ~-3 ~48 ~-1 ~3 minecraft:stone_bricks
fill ~-48 ~ ~-2 ~48 ~3 ~2 minecraft:air
fill ~-48 ~ ~ ~48 ~ ~ minecraft:rail[shape=east_west]
fill ~-48 ~ ~-3 ~48 ~1 ~-3 minecraft:tuff_bricks
fill ~-48 ~ ~3 ~48 ~1 ~3 minecraft:tuff_bricks
# Roofed landing and a cut walking approach on the north side of the through-line.
fill ~9 ~-3 ~-17 ~15 ~-1 ~-3 minecraft:cobbled_deepslate
fill ~9 ~-1 ~-17 ~15 ~-1 ~-3 minecraft:polished_andesite
fill ~8 ~ ~-20 ~16 ~4 ~-3 minecraft:stone_bricks hollow
fill ~9 ~ ~-19 ~15 ~3 ~-4 minecraft:air
# The hollow landing must not replace the original hatch or its attachment.
setblock ~11 ~-1 ~-19 minecraft:stone_bricks
setblock ~11 ~ ~-19 minecraft:stone_bricks
setblock ~11 ~ ~-18 minecraft:iron_trapdoor[facing=south,half=bottom,open=false,powered=false]
fill ~11 ~ ~-3 ~13 ~2 ~-3 minecraft:air
fill ~9 ~4 ~-19 ~15 ~4 ~-4 minecraft:deepslate_tiles
fill ~10 ~5 ~-16 ~14 ~5 ~-9 minecraft:deepslate_tiles
fill ~11 ~6 ~-16 ~13 ~6 ~-9 minecraft:deepslate_tile_slab[type=bottom]
fill ~9 ~ ~-14 ~9 ~3 ~-14 minecraft:dark_oak_log[axis=y]
fill ~15 ~ ~-14 ~15 ~3 ~-14 minecraft:dark_oak_log[axis=y]
fill ~9 ~3 ~-14 ~15 ~3 ~-14 minecraft:dark_oak_log[axis=x]
setblock ~10 ~2 ~-14 minecraft:lantern[hanging=true]
setblock ~14 ~2 ~-14 minecraft:lantern[hanging=true]
setblock ~12 ~2 ~-19 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["SURFACE LINE","Track this way","Turn toward","the next signal"]}}
summon minecraft:marker ~ ~ ~ {Tags:["qt_surface_return"]}
