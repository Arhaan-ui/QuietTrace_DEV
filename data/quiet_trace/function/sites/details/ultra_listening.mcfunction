# ULTRA DETAIL — external signal conduit, weathered cable pylons and a buried return line.
fill ~12 ~-1 ~11 ~13 ~-1 ~24 minecraft:polished_deepslate
fill ~12 ~0 ~12 ~12 ~4 ~12 minecraft:cut_copper
fill ~13 ~0 ~12 ~13 ~4 ~12 minecraft:oxidized_copper
fill ~12 ~0 ~18 ~12 ~4 ~18 minecraft:cut_copper
fill ~13 ~0 ~18 ~13 ~4 ~18 minecraft:weathered_copper
fill ~12 ~0 ~24 ~12 ~4 ~24 minecraft:cut_copper
fill ~13 ~0 ~24 ~13 ~4 ~24 minecraft:oxidized_copper
fill ~12 ~5 ~12 ~13 ~5 ~24 minecraft:cut_copper
fill ~12 ~4 ~12 ~13 ~4 ~24 minecraft:iron_chain[axis=y]
setblock ~12 ~3 ~12 minecraft:lantern[hanging=true]
setblock ~13 ~3 ~18 minecraft:soul_lantern[hanging=true]
setblock ~12 ~3 ~24 minecraft:lantern[hanging=true]
setblock ~13 ~-2 ~24 minecraft:lightning_rod[facing=down,waterlogged=false]
setblock ~13 ~-3 ~24 minecraft:cut_copper
setblock ~13 ~-4 ~24 minecraft:cut_copper
setblock ~13 ~-5 ~24 minecraft:cut_copper
setblock ~12 ~-1 ~16 minecraft:mossy_stone_bricks
setblock ~13 ~-1 ~16 minecraft:cracked_deepslate_bricks
setblock ~12 ~0 ~16 minecraft:iron_bars
setblock ~13 ~0 ~16 minecraft:iron_bars

# Sound blocks use the instrument implied by their actual support blocks: stone = bass drum, carpet = harp.
setblock ~-6 ~-16 ~-6 minecraft:note_block[instrument=basedrum,note=12,powered=false]
setblock ~6 ~-16 ~-6 minecraft:note_block[instrument=basedrum,note=12,powered=false]
setblock ~-6 ~-16 ~6 minecraft:note_block[instrument=basedrum,note=12,powered=false]
setblock ~6 ~-16 ~6 minecraft:note_block[instrument=basedrum,note=12,powered=false]
setblock ~-2 ~-15 ~-8 minecraft:note_block[instrument=basedrum,note=2,powered=false]
setblock ~2 ~-15 ~-8 minecraft:note_block[instrument=basedrum,note=5,powered=false]
setblock ~-2 ~-15 ~5 minecraft:note_block[instrument=basedrum,note=4,powered=false]
