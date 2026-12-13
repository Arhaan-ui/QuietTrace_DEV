# SITE 15 — COPY VAULT. The shelves store records that pre-date their originals.
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_copy_vault"]}
fill ~-20 ~-2 ~-15 ~20 ~-1 ~15 minecraft:cobbled_deepslate
fill ~-19 ~0 ~-14 ~19 ~0 ~14 minecraft:polished_deepslate
fill ~-19 ~1 ~-14 ~19 ~8 ~14 minecraft:deepslate_bricks hollow
fill ~-18 ~8 ~-13 ~18 ~8 ~13 minecraft:deepslate_tiles
# Uneven old repairs break up the long shelf walls without forming a repeated pattern.
fill ~-19 ~1 ~-10 ~-19 ~3 ~-8 minecraft:mossy_stone_bricks
fill ~19 ~2 ~8 ~19 ~4 ~10 minecraft:cracked_deepslate_bricks
fill ~-4 ~1 ~-14 ~-1 ~2 ~-14 minecraft:cracked_deepslate_bricks
fill ~8 ~1 ~14 ~11 ~2 ~14 minecraft:mossy_stone_bricks
# Thick piers and cross-beams support the high roof.
fill ~-17 ~1 ~-12 ~-17 ~7 ~-12 minecraft:dark_oak_log[axis=y]
fill ~17 ~1 ~-12 ~17 ~7 ~-12 minecraft:dark_oak_log[axis=y]
fill ~-17 ~1 ~12 ~-17 ~7 ~12 minecraft:dark_oak_log[axis=y]
fill ~17 ~1 ~12 ~17 ~7 ~12 minecraft:dark_oak_log[axis=y]
fill ~-17 ~7 ~-12 ~17 ~7 ~-12 minecraft:spruce_log[axis=x]
fill ~-17 ~7 ~12 ~17 ~7 ~12 minecraft:spruce_log[axis=x]
fill ~-17 ~7 ~-11 ~-17 ~7 ~11 minecraft:spruce_log[axis=z]
fill ~17 ~7 ~-11 ~17 ~7 ~11 minecraft:spruce_log[axis=z]
# Stacks are full blocks resting on the floor, with short aisles between them.
fill ~-15 ~1 ~-10 ~-12 ~5 ~-8 minecraft:bookshelf
fill ~-8 ~1 ~-10 ~-5 ~5 ~-8 minecraft:bookshelf
fill ~5 ~1 ~-10 ~8 ~5 ~-8 minecraft:bookshelf
fill ~12 ~1 ~-10 ~15 ~5 ~-8 minecraft:bookshelf
fill ~-15 ~1 ~8 ~-12 ~5 ~10 minecraft:bookshelf
fill ~-8 ~1 ~8 ~-5 ~5 ~10 minecraft:bookshelf
fill ~5 ~1 ~8 ~8 ~5 ~10 minecraft:bookshelf
fill ~12 ~1 ~8 ~15 ~5 ~10 minecraft:bookshelf
# Four archive desks and their floor keys. Each key is a separate, easy interaction.
fill ~-8 ~0 ~-6 ~-4 ~0 ~-3 minecraft:dark_oak_planks
fill ~4 ~0 ~-6 ~8 ~0 ~-3 minecraft:dark_oak_planks
fill ~-8 ~0 ~3 ~-4 ~0 ~6 minecraft:dark_oak_planks
fill ~4 ~0 ~3 ~8 ~0 ~6 minecraft:dark_oak_planks
setblock ~-6 ~1 ~-5 minecraft:lectern[facing=south,has_book=false]
setblock ~6 ~1 ~-5 minecraft:lectern[facing=south,has_book=false]
setblock ~-6 ~1 ~5 minecraft:lectern[facing=north,has_book=false]
setblock ~6 ~1 ~5 minecraft:lectern[facing=north,has_book=false]
setblock ~-6 ~1 ~-3 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~6 ~1 ~-3 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~-6 ~1 ~3 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~6 ~1 ~3 minecraft:stone_button[face=floor,facing=north,powered=false]
# Central collation table, four supported lamps and the locked forward door.
fill ~-3 ~0 ~-6 ~3 ~0 ~-3 minecraft:polished_blackstone_bricks
setblock ~-1 ~1 ~-5 minecraft:cartography_table
setblock ~1 ~1 ~-5 minecraft:chiseled_bookshelf[facing=north,slot_0_occupied=false,slot_1_occupied=false,slot_2_occupied=false,slot_3_occupied=false,slot_4_occupied=false,slot_5_occupied=false]
setblock ~0 ~1 ~-3 minecraft:stone_button[face=floor,facing=north,powered=false]
# The main rail line crosses the centre of the vault and is supported on the floor.
fill ~-19 ~1 ~0 ~19 ~1 ~0 minecraft:rail[shape=east_west]
fill ~-19 ~0 ~0 ~19 ~0 ~0 minecraft:polished_deepslate
# The main rail aperture stays clear; a side door protects the duplicate-index room.
fill ~19 ~1 ~-2 ~19 ~4 ~2 minecraft:air
# Stone lintels close the top of both portal openings and meet the tunnel roofs.
fill ~-19 ~4 ~-3 ~-19 ~4 ~3 minecraft:deepslate_tiles
fill ~19 ~4 ~-3 ~19 ~4 ~3 minecraft:deepslate_tiles
setblock ~-19 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~19 ~1 ~0 minecraft:rail[shape=east_west]
# A two-block iron-bar gate holds the forward centre rail until all four copies are reconciled.
fill ~19 ~1 ~-2 ~19 ~3 ~2 minecraft:iron_bars[north=true,east=false,south=true,west=false,waterlogged=false]
fill ~19 ~1 ~4 ~19 ~4 ~4 minecraft:air
setblock ~19 ~4 ~4 minecraft:deepslate_tiles
# Carve the side index room before constructing its floor and lining.
fill ~20 ~1 ~3 ~32 ~3 ~5 minecraft:air
setblock ~19 ~1 ~4 minecraft:iron_door[facing=east,half=lower,hinge=left,open=false,powered=false]
setblock ~19 ~2 ~4 minecraft:iron_door[facing=east,half=upper,hinge=left,open=false,powered=false]
fill ~20 ~0 ~3 ~32 ~0 ~5 minecraft:polished_deepslate
fill ~20 ~1 ~3 ~32 ~4 ~3 minecraft:deepslate_bricks
fill ~20 ~1 ~5 ~32 ~4 ~5 minecraft:deepslate_bricks
fill ~20 ~4 ~3 ~32 ~4 ~5 minecraft:deepslate_tiles
fill ~32 ~1 ~3 ~32 ~3 ~5 minecraft:deepslate_bricks
setblock ~29 ~1 ~4 minecraft:barrel[facing=up]
item replace block ~29 ~1 ~4 container.13 with minecraft:written_book[written_book_content={title:'Duplicate Index Slip',author:'Ada Dyer',generation:0,pages:['The side room contains a copy of the first register. It is dated before the field camp was built. The map in its last page shows the Crossroads, the Switchyard and a place labelled HOME, but HOME has no coordinates.','The only correction is written in the same hand as the first journal: the world is not missing from the map. It is missing from the world.']}] 1
# Register cabinet and middle-slot journal.
setblock ~-16 ~1 ~-12 minecraft:barrel[facing=up]
item replace block ~-16 ~1 ~-12 container.13 with minecraft:written_book[written_book_content={title:'Copy Vault Index',author:'Ada Dyer',generation:0,pages:['The vault contains four copies of the survey register. Each is written in a different hand, but the dates are identical. The copies are older than the people who signed them.','We are looking for a world that does not exist. The survey grid ends at the ridge, yet the Copy Vault has a complete map of the other side. The place names are legible; the terrain is blank.','Press each of the four desk keys. The order does not matter. When the four copies agree, the centre rail gate to the Switchyard should release. The side index room holds one more copy. Do not add a fifth record.']}] 1
# Track stubs leave the room west and east at the same floor height as the archive desks.
# Carve the east/west rail passage interiors before laying the floor, lining and roof.
fill ~-48 ~1 ~-2 ~-20 ~3 ~2 minecraft:air
fill ~20 ~1 ~-2 ~48 ~3 ~2 minecraft:air
fill ~-48 ~0 ~-3 ~-20 ~0 ~3 minecraft:polished_deepslate
fill ~20 ~0 ~-3 ~48 ~0 ~3 minecraft:polished_deepslate
fill ~-48 ~1 ~0 ~-20 ~1 ~0 minecraft:rail[shape=east_west]
fill ~20 ~1 ~0 ~48 ~1 ~0 minecraft:rail[shape=east_west]
fill ~-48 ~1 ~-3 ~-20 ~4 ~-3 minecraft:deepslate_bricks
fill ~-48 ~1 ~3 ~-20 ~4 ~3 minecraft:deepslate_bricks
fill ~20 ~1 ~-3 ~48 ~4 ~-3 minecraft:deepslate_bricks
fill ~20 ~1 ~3 ~48 ~4 ~3 minecraft:deepslate_bricks
fill ~-48 ~4 ~-3 ~-20 ~4 ~3 minecraft:deepslate_tiles
fill ~20 ~4 ~-3 ~48 ~4 ~3 minecraft:deepslate_tiles
fill ~-19 ~1 ~-2 ~-19 ~4 ~2 minecraft:air
fill ~-19 ~4 ~-3 ~-19 ~4 ~3 minecraft:deepslate_tiles
fill ~19 ~1 ~-2 ~19 ~4 ~2 minecraft:air replace minecraft:deepslate_bricks
setblock ~-19 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~-7 ~7 ~-10 minecraft:iron_chain[axis=y]
setblock ~-7 ~6 ~-10 minecraft:lantern[hanging=true]
setblock ~7 ~7 ~10 minecraft:iron_chain[axis=y]
setblock ~7 ~6 ~10 minecraft:lantern[hanging=true]
