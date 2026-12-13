# SITE 03 - NORTH CUT HALT
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_station"]}
fill ~-12 ~-1 ~-7 ~12 ~-1 ~7 minecraft:gravel
fill ~-11 ~0 ~-6 ~11 ~0 ~6 minecraft:stone_bricks
fill ~-12 ~0 ~0 ~12 ~0 ~0 minecraft:polished_andesite
setblock ~-11 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~-9 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~-7 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~-5 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~-3 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~-1 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~1 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~3 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~5 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~7 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~9 ~1 ~0 minecraft:rail[shape=east_west]
setblock ~11 ~1 ~0 minecraft:rail[shape=east_west]
fill ~-11 ~0 ~-5 ~11 ~0 ~-4 minecraft:stone_bricks
fill ~-11 ~0 ~4 ~11 ~0 ~5 minecraft:stone_bricks
fill ~-8 ~1 ~-6 ~-1 ~4 ~-1 minecraft:bricks hollow
# Keep the y=0 foundation as the floor; the hollow shell bottom is not a second floor.
fill ~-7 ~1 ~-5 ~-2 ~1 ~-2 minecraft:air
fill ~-7 ~0 ~-5 ~-2 ~0 ~-2 minecraft:spruce_planks
fill ~-9 ~5 ~-7 ~0 ~5 ~0 minecraft:spruce_planks
fill ~-8 ~6 ~-6 ~0 ~6 ~0 minecraft:dark_oak_slab[type=bottom]
setblock ~-7 ~2 ~-6 minecraft:glass_pane
setblock ~-2 ~2 ~-6 minecraft:glass_pane
setblock ~-5 ~1 ~-1 minecraft:dark_oak_door[facing=north,half=lower,hinge=left,open=false,powered=false]
setblock ~-5 ~2 ~-1 minecraft:dark_oak_door[facing=north,half=upper,hinge=left,open=false,powered=false]
setblock ~-3 ~1 ~-3 minecraft:lectern[facing=east,has_book=false]
setblock ~-7 ~1 ~-3 minecraft:barrel[facing=up]
setblock ~-2 ~1 ~-3 minecraft:lantern[hanging=false]
setblock ~-6 ~1 ~-5 minecraft:composter
fill ~1 ~4 ~-5 ~10 ~4 ~5 minecraft:oak_slab[type=bottom]
fill ~2 ~1 ~-4 ~2 ~3 ~-4 minecraft:oak_fence
fill ~2 ~1 ~4 ~2 ~3 ~4 minecraft:oak_fence
fill ~5 ~1 ~-4 ~5 ~3 ~-4 minecraft:oak_fence
fill ~5 ~1 ~4 ~5 ~3 ~4 minecraft:oak_fence
fill ~9 ~1 ~-4 ~9 ~3 ~-4 minecraft:oak_fence
fill ~9 ~1 ~4 ~9 ~3 ~4 minecraft:oak_fence
# A timber perimeter beam ties the four canopy posts together and supports the slab roof.
fill ~2 ~3 ~-4 ~2 ~3 ~4 minecraft:stripped_oak_log[axis=z]
fill ~5 ~3 ~-4 ~5 ~3 ~4 minecraft:stripped_oak_log[axis=z]
fill ~9 ~3 ~-4 ~9 ~3 ~4 minecraft:stripped_oak_log[axis=z]
fill ~2 ~3 ~-4 ~9 ~3 ~-4 minecraft:stripped_oak_log[axis=x]
fill ~2 ~3 ~4 ~9 ~3 ~4 minecraft:stripped_oak_log[axis=x]
fill ~3 ~1 ~-3 ~8 ~1 ~-3 minecraft:oak_slab[type=bottom]
fill ~6 ~1 ~-6 ~6 ~6 ~-6 minecraft:stripped_oak_log[axis=y]
fill ~8 ~1 ~-6 ~8 ~6 ~-6 minecraft:stripped_oak_log[axis=y]
fill ~6 ~7 ~-6 ~6 ~7 ~0 minecraft:stripped_oak_log[axis=z]
fill ~8 ~7 ~-6 ~8 ~7 ~0 minecraft:stripped_oak_log[axis=z]
fill ~6 ~7 ~0 ~8 ~7 ~0 minecraft:stripped_oak_log[axis=x]
setblock ~7 ~6 ~0 minecraft:iron_chain[axis=y]
setblock ~7 ~5 ~0 minecraft:lantern[hanging=true]
setblock ~11 ~1 ~-2 minecraft:bell[attachment=floor,facing=north,powered=false]
setblock ~11 ~2 ~-2 minecraft:iron_chain[axis=y]
# Add architectural details before creating the journal containers.
function quiet_trace:sites/details/station
function quiet_trace:sites/details/refine_station
function quiet_trace:sites/details/patina_station
function quiet_trace:sites/details/extra_station
setblock ~-7 ~1 ~-5 minecraft:barrel[facing=up]
function quiet_trace:sites/details/ultra_station
function quiet_trace:sites/details/interaction_station
item replace block ~-7 ~1 ~-5 container.13 with minecraft:written_book[written_book_content={title:'Station Ledger',author:'Ilyan Rook',generation:0,pages:['North Cut Halt has been closed for eleven years. The rails are rusty, but the signal lamp is lit. The bell rings when no train is near.','At 02:10 the bell rang four times. After a short pause, it rang once more from beneath the platform. No train came. Nothing moved below the boards.','The Signal Tower stands east and north of the rail stop. Watch the lamp from above. Count its flashes. A spare cart is in this ledger barrel. Place it on the westmost rail, board it, then pull the small release lever beside the platform track. The hut lever only tests its lamp; the release lever starts the cart. Ride over the detector plate; the bell answers movement, not the hand lever in the cabin.']}] 1
item replace block ~-7 ~1 ~-5 container.1 with minecraft:minecart 1
setblock ~4 ~1 ~2 minecraft:barrel[facing=up]
item replace block ~4 ~1 ~2 container.13 with minecraft:written_book[written_book_content={title:'Signal Log',author:'Ada Dyer',generation:0,pages:['I took the lamp out of its socket. It went dark in my hands. The empty socket still shone. I left the lamp on the desk and went outside.','The next morning, the lamp was back. A note said YOU ARE EARLY. I did not write it. The note was dated tomorrow.','From the tower, the light appears in a different window. I want to see whether its flashes match the bell.']}] 1

# Professionally finished architectural detailing.
