# LINE ZERO — a real underground minecart gallery below Morrow Cut.
# The entire tunnel is carved and lined: solid floor, continuous roof, side walls and end caps.
fill ~-23 ~-12 ~-3 ~23 ~-10 ~3 minecraft:air
fill ~-24 ~-13 ~-4 ~24 ~-13 ~4 minecraft:polished_deepslate
fill ~-24 ~-12 ~-4 ~24 ~-10 ~-4 minecraft:deepslate_bricks
fill ~-24 ~-12 ~4 ~24 ~-10 ~4 minecraft:deepslate_bricks
fill ~-24 ~-9 ~-4 ~24 ~-9 ~4 minecraft:deepslate_bricks
fill ~-24 ~-12 ~-3 ~-24 ~-10 ~3 minecraft:deepslate_bricks
fill ~24 ~-12 ~-3 ~24 ~-10 ~3 minecraft:deepslate_bricks
# The west and east termini have safe bumpers; the line is a single continuous east-west route.
fill ~-21 ~-12 ~0 ~21 ~-12 ~0 minecraft:rail[shape=east_west]
fill ~-21 ~-12 ~0 ~-21 ~-10 ~0 minecraft:deepslate_bricks
fill ~21 ~-12 ~0 ~21 ~-10 ~0 minecraft:deepslate_bricks
# Restore the final rail tiles after constructing the side bumpers; cart path ends at a solid stop beyond each rail.
# The first three powered rails remain off until the west-end release lever is pulled.
setblock ~-20 ~-12 ~0 minecraft:powered_rail[shape=east_west,powered=false,waterlogged=false]
setblock ~-19 ~-12 ~0 minecraft:powered_rail[shape=east_west,powered=false,waterlogged=false]
setblock ~-18 ~-12 ~0 minecraft:powered_rail[shape=east_west,powered=false,waterlogged=false]
setblock ~-20 ~-13 ~0 minecraft:polished_deepslate
setblock ~-19 ~-13 ~0 minecraft:polished_deepslate
setblock ~-18 ~-13 ~0 minecraft:polished_deepslate
# Pulling the lever powers the solid west end-stop, directly activating the adjacent first rail.
# Connected powered rails carry that activation through the short starting section and send the cart east.
setblock ~-21 ~-11 ~0 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~19 ~-12 ~0 minecraft:rail[shape=east_west]
setblock ~20 ~-12 ~0 minecraft:rail[shape=east_west]
# Four two-block acceleration zones are powered from dedicated redstone blocks beneath the rails; together with the three-rail launch section, the line has eleven powered rails.
# Keep the floor solid beneath the manually switched launch rails; no permanent power source here.
setblock ~-19 ~-13 ~0 minecraft:polished_deepslate
setblock ~-18 ~-13 ~0 minecraft:polished_deepslate
setblock ~-11 ~-13 ~0 minecraft:redstone_block
setblock ~-10 ~-13 ~0 minecraft:redstone_block
setblock ~-2 ~-13 ~0 minecraft:redstone_block
setblock ~-1 ~-13 ~0 minecraft:redstone_block
setblock ~7 ~-13 ~0 minecraft:redstone_block
setblock ~8 ~-13 ~0 minecraft:redstone_block
setblock ~16 ~-13 ~0 minecraft:redstone_block
setblock ~17 ~-13 ~0 minecraft:redstone_block
setblock ~-19 ~-12 ~0 minecraft:powered_rail[shape=east_west,powered=false,waterlogged=false]
setblock ~-18 ~-12 ~0 minecraft:powered_rail[shape=east_west,powered=false,waterlogged=false]
setblock ~-11 ~-12 ~0 minecraft:powered_rail[shape=east_west,powered=true,waterlogged=false]
setblock ~-10 ~-12 ~0 minecraft:powered_rail[shape=east_west,powered=true,waterlogged=false]
setblock ~-2 ~-12 ~0 minecraft:powered_rail[shape=east_west,powered=true,waterlogged=false]
setblock ~-1 ~-12 ~0 minecraft:powered_rail[shape=east_west,powered=true,waterlogged=false]
setblock ~7 ~-12 ~0 minecraft:powered_rail[shape=east_west,powered=true,waterlogged=false]
setblock ~8 ~-12 ~0 minecraft:powered_rail[shape=east_west,powered=true,waterlogged=false]
setblock ~16 ~-12 ~0 minecraft:powered_rail[shape=east_west,powered=true,waterlogged=false]
setblock ~17 ~-12 ~0 minecraft:powered_rail[shape=east_west,powered=true,waterlogged=false]
# Four detector plates drive four separate note blocks and lamps. The fifth interval has no detector or wire.
# Moss pads beneath the note blocks preserve the intended harp instrument (note-block sounds depend on the support block).
setblock ~-15 ~-13 ~2 minecraft:moss_block
setblock ~-5 ~-13 ~2 minecraft:moss_block
setblock ~5 ~-13 ~2 minecraft:moss_block
setblock ~15 ~-13 ~2 minecraft:moss_block
setblock ~-15 ~-12 ~0 minecraft:detector_rail[shape=east_west,powered=false,waterlogged=false]
setblock ~-5 ~-12 ~0 minecraft:detector_rail[shape=east_west,powered=false,waterlogged=false]
setblock ~5 ~-12 ~0 minecraft:detector_rail[shape=east_west,powered=false,waterlogged=false]
setblock ~15 ~-12 ~0 minecraft:detector_rail[shape=east_west,powered=false,waterlogged=false]
setblock ~-15 ~-12 ~1 minecraft:redstone_wire
setblock ~-5 ~-12 ~1 minecraft:redstone_wire
setblock ~5 ~-12 ~1 minecraft:redstone_wire
setblock ~15 ~-12 ~1 minecraft:redstone_wire
setblock ~-15 ~-12 ~2 minecraft:note_block[instrument=harp,note=5,powered=false]
setblock ~-5 ~-12 ~2 minecraft:note_block[instrument=harp,note=9,powered=false]
setblock ~5 ~-12 ~2 minecraft:note_block[instrument=harp,note=13,powered=false]
setblock ~15 ~-12 ~2 minecraft:note_block[instrument=harp,note=17,powered=false]
setblock ~-14 ~-12 ~1 minecraft:redstone_lamp
setblock ~-4 ~-12 ~1 minecraft:redstone_lamp
setblock ~6 ~-12 ~1 minecraft:redstone_lamp
setblock ~16 ~-12 ~1 minecraft:redstone_lamp
# Timber arches and mineral stains make the tunnel feel mined, repaired and abandoned rather than freshly dug.
fill ~-18 ~-12 ~-3 ~-18 ~-10 ~-3 minecraft:spruce_log[axis=y]
fill ~-18 ~-12 ~3 ~-18 ~-10 ~3 minecraft:spruce_log[axis=y]
fill ~-18 ~-9 ~-3 ~-18 ~-9 ~3 minecraft:spruce_log[axis=z]
fill ~-10 ~-12 ~-3 ~-10 ~-10 ~-3 minecraft:stripped_spruce_log[axis=y]
fill ~-10 ~-12 ~3 ~-10 ~-10 ~3 minecraft:stripped_spruce_log[axis=y]
fill ~-10 ~-9 ~-3 ~-10 ~-9 ~3 minecraft:spruce_log[axis=z]
fill ~-2 ~-12 ~-3 ~-2 ~-10 ~-3 minecraft:spruce_log[axis=y]
fill ~-2 ~-12 ~3 ~-2 ~-10 ~3 minecraft:spruce_log[axis=y]
fill ~-2 ~-9 ~-3 ~-2 ~-9 ~3 minecraft:spruce_log[axis=z]
fill ~6 ~-12 ~-3 ~6 ~-10 ~-3 minecraft:stripped_spruce_log[axis=y]
fill ~6 ~-12 ~3 ~6 ~-10 ~3 minecraft:stripped_spruce_log[axis=y]
fill ~6 ~-9 ~-3 ~6 ~-9 ~3 minecraft:spruce_log[axis=z]
fill ~14 ~-12 ~-3 ~14 ~-10 ~-3 minecraft:spruce_log[axis=y]
fill ~14 ~-12 ~3 ~14 ~-10 ~3 minecraft:spruce_log[axis=y]
fill ~14 ~-9 ~-3 ~14 ~-9 ~3 minecraft:spruce_log[axis=z]
fill ~22 ~-12 ~-3 ~22 ~-10 ~-3 minecraft:spruce_log[axis=y]
fill ~22 ~-12 ~3 ~22 ~-10 ~3 minecraft:spruce_log[axis=y]
fill ~22 ~-9 ~-3 ~22 ~-9 ~3 minecraft:spruce_log[axis=z]
# Wall-side lamps have solid support and stay clear of the rail cart envelope.
setblock ~-14 ~-12 ~-3 minecraft:polished_deepslate
setblock ~-14 ~-11 ~-3 minecraft:soul_lantern[hanging=false]
setblock ~-2 ~-12 ~-3 minecraft:polished_deepslate
setblock ~-2 ~-11 ~-3 minecraft:lantern[hanging=false]
setblock ~10 ~-12 ~-3 minecraft:polished_deepslate
setblock ~10 ~-11 ~-3 minecraft:soul_lantern[hanging=false]
# A real one-block floor hatch opens from the quarry floor into a two-wide access throat.
# The upper trapdoor sits in the floor plane; below it, the ladder is continuous to the rail gallery.
fill ~3 ~-9 ~-3 ~4 ~-4 ~-2 minecraft:air
setblock ~4 ~-3 ~-3 minecraft:iron_trapdoor[half=top,facing=west,open=false,powered=false,waterlogged=false]
fill ~4 ~-12 ~-3 ~4 ~-4 ~-3 minecraft:ladder[facing=west]
fill ~5 ~-12 ~-3 ~5 ~-4 ~-3 minecraft:polished_deepslate
# A cracked/mossy rim makes the hatch findable while keeping the opening clear.
setblock ~3 ~-3 ~-3 minecraft:cracked_deepslate_bricks
setblock ~5 ~-3 ~-3 minecraft:mossy_stone_bricks
# The hatch has a reachable floor button on its rim; pressing it releases the iron trapdoor.
setblock ~3 ~-2 ~-3 minecraft:stone_button[face=floor,facing=north,powered=false]
# The west-end locker contains a minecart. The east-end log explains the four-note circuit.
setblock ~-20 ~-12 ~-3 minecraft:barrel[facing=south]
item replace block ~-20 ~-12 ~-3 container.0 with minecraft:minecart 1
setblock ~19 ~-12 ~-3 minecraft:barrel[facing=south]
item replace block ~19 ~-12 ~-3 container.13 with minecraft:written_book[written_book_content={title:'Line Zero: Maintainer Card',author:'Mara Bell',generation:0,pages:['Press the small floor key on the hatch rim to release the iron trapdoor. The ladder drops to Line Zero. The cart is kept at the west end. Place the cart on the westernmost rail beside the locker and board it. Then pull the small lever mounted on the west end-stop to release the launch; ride east through the four plates and leave it at the far service bay.','Four detector plates sit beneath four lamps. Each plate powers one note as the cart passes. The notes are not a warning. They are the four names in the survey register, spoken without a voice.','The last stretch has no detector, no wire and no fifth note. Ilyan wanted to fill it in. E. Vale made us leave it empty. The Listening Place uses the same pattern.']}] 1
