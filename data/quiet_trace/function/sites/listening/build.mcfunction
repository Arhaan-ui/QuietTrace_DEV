# SITE 10 - THE LISTENING PLACE
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_listening"]}
summon minecraft:marker ~ ~-13 ~ {Tags:["qt_final_room"]}
fill ~-6 ~-1 ~-6 ~6 ~-1 ~6 minecraft:cobbled_deepslate
fill ~-5 ~0 ~-5 ~5 ~3 ~5 minecraft:polished_deepslate hollow
fill ~-6 ~3 ~-6 ~6 ~3 ~6 minecraft:deepslate_brick_slab[type=bottom]
setblock ~0 ~1 ~5 minecraft:iron_door[facing=south,half=lower,hinge=left,open=false,powered=false]
setblock ~0 ~2 ~5 minecraft:iron_door[facing=south,half=upper,hinge=left,open=false,powered=false]
setblock ~0 ~1 ~0 minecraft:air
fill ~4 ~-10 ~0 ~4 ~-1 ~0 minecraft:air
fill ~5 ~-16 ~0 ~5 ~1 ~0 minecraft:polished_deepslate
setblock ~4 ~-16 ~0 minecraft:ladder[facing=west]
setblock ~4 ~-15 ~0 minecraft:ladder[facing=west]
setblock ~4 ~-14 ~0 minecraft:ladder[facing=west]
setblock ~4 ~-13 ~0 minecraft:ladder[facing=west]
setblock ~4 ~-12 ~0 minecraft:ladder[facing=west]
setblock ~4 ~-11 ~0 minecraft:ladder[facing=west]
setblock ~4 ~-10 ~0 minecraft:ladder[facing=west]
setblock ~4 ~-9 ~0 minecraft:ladder[facing=west]
setblock ~4 ~-8 ~0 minecraft:ladder[facing=west]
setblock ~4 ~-7 ~0 minecraft:ladder[facing=west]
setblock ~4 ~-6 ~0 minecraft:ladder[facing=west]
setblock ~4 ~-5 ~0 minecraft:ladder[facing=west]
setblock ~4 ~-4 ~0 minecraft:ladder[facing=west]
setblock ~4 ~-3 ~0 minecraft:ladder[facing=west]
setblock ~4 ~-2 ~0 minecraft:ladder[facing=west]
setblock ~4 ~-1 ~0 minecraft:ladder[facing=west]
setblock ~4 ~0 ~0 minecraft:ladder[facing=west]
setblock ~4 ~1 ~0 minecraft:air
setblock ~4 ~2 ~0 minecraft:air
fill ~-11 ~-17 ~-11 ~11 ~-9 ~11 minecraft:deepslate_bricks hollow
fill ~-10 ~-17 ~-10 ~10 ~-17 ~10 minecraft:polished_deepslate
fill ~-9 ~-16 ~-9 ~9 ~-10 ~9 minecraft:air
fill ~-9 ~-16 ~-9 ~-9 ~-10 ~-9 minecraft:polished_blackstone_bricks
setblock ~-9 ~-10 ~-9 minecraft:iron_chain[axis=y]
fill ~9 ~-16 ~-9 ~9 ~-10 ~-9 minecraft:polished_blackstone_bricks
setblock ~9 ~-10 ~-9 minecraft:iron_chain[axis=y]
fill ~-9 ~-16 ~9 ~-9 ~-10 ~9 minecraft:polished_blackstone_bricks
setblock ~-9 ~-10 ~9 minecraft:iron_chain[axis=y]
fill ~9 ~-16 ~9 ~9 ~-10 ~9 minecraft:polished_blackstone_bricks
setblock ~9 ~-10 ~9 minecraft:iron_chain[axis=y]
fill ~-6 ~-16 ~0 ~-6 ~-10 ~0 minecraft:polished_blackstone_bricks
setblock ~-6 ~-10 ~0 minecraft:iron_chain[axis=y]
fill ~6 ~-16 ~0 ~6 ~-10 ~0 minecraft:polished_blackstone_bricks
setblock ~6 ~-10 ~0 minecraft:iron_chain[axis=y]
fill ~0 ~-16 ~-6 ~0 ~-10 ~-6 minecraft:polished_blackstone_bricks
setblock ~0 ~-10 ~-6 minecraft:iron_chain[axis=y]
fill ~0 ~-16 ~6 ~0 ~-10 ~6 minecraft:polished_blackstone_bricks
setblock ~0 ~-10 ~6 minecraft:iron_chain[axis=y]
fill ~-3 ~-16 ~-3 ~3 ~-16 ~3 minecraft:polished_blackstone
fill ~-2 ~-15 ~-2 ~2 ~-14 ~2 minecraft:amethyst_block
setblock ~0 ~-13 ~0 minecraft:lightning_rod[facing=up,waterlogged=false]
setblock ~-4 ~-15 ~0 minecraft:sculk_sensor[sculk_sensor_phase=inactive,power=0,waterlogged=false]
setblock ~-4 ~-14 ~0 minecraft:lantern[hanging=false]
setblock ~4 ~-15 ~0 minecraft:sculk_sensor[sculk_sensor_phase=inactive,power=0,waterlogged=false]
setblock ~4 ~-14 ~0 minecraft:lantern[hanging=false]
setblock ~0 ~-15 ~-4 minecraft:sculk_sensor[sculk_sensor_phase=inactive,power=0,waterlogged=false]
setblock ~0 ~-14 ~-4 minecraft:lantern[hanging=false]
setblock ~0 ~-15 ~4 minecraft:sculk_sensor[sculk_sensor_phase=inactive,power=0,waterlogged=false]
setblock ~0 ~-14 ~4 minecraft:lantern[hanging=false]
fill ~-8 ~-16 ~-3 ~-6 ~-10 ~3 minecraft:deepslate_bricks hollow
fill ~6 ~-16 ~-3 ~8 ~-10 ~3 minecraft:deepslate_bricks hollow
fill ~-3 ~-16 ~6 ~3 ~-10 ~8 minecraft:deepslate_bricks hollow
fill ~-8 ~-16 ~-1 ~-6 ~-16 ~1 minecraft:blue_concrete
setblock ~-7 ~-15 ~0 minecraft:lightning_rod[facing=up,waterlogged=false]
fill ~6 ~-16 ~-1 ~8 ~-16 ~1 minecraft:green_concrete
setblock ~7 ~-15 ~0 minecraft:lightning_rod[facing=up,waterlogged=false]
fill ~-1 ~-16 ~6 ~1 ~-16 ~8 minecraft:red_concrete
setblock ~0 ~-15 ~7 minecraft:lightning_rod[facing=up,waterlogged=false]
setblock ~-8 ~-15 ~-7 minecraft:lantern[hanging=false]
setblock ~8 ~-15 ~7 minecraft:lantern[hanging=false]
# Add architectural details before creating the journal containers.
function quiet_trace:sites/details/listening
function quiet_trace:sites/details/refine_listening
function quiet_trace:sites/details/patina_listening
function quiet_trace:sites/details/extra_listening
# Close the obsolete centreline and rebuild a continuous, wall-backed side ladder.
fill ~1 ~-8 ~0 ~1 ~-2 ~0 minecraft:air
setblock ~1 ~-1 ~0 minecraft:cobbled_deepslate
fill ~5 ~-16 ~0 ~5 ~1 ~0 minecraft:polished_deepslate
fill ~4 ~-16 ~0 ~4 ~1 ~0 minecraft:ladder[facing=west]
# Move the east-side sensor off the ladder route while retaining its pair of signals.
setblock ~4 ~-15 ~2 minecraft:sculk_sensor[sculk_sensor_phase=inactive,power=0,waterlogged=false]
setblock ~4 ~-14 ~2 minecraft:lantern[hanging=false]
setblock ~0 ~-15 ~9 minecraft:barrel[facing=up]
function quiet_trace:sites/details/ultra_listening
function quiet_trace:sites/details/interaction_listening
item replace block ~0 ~-15 ~9 container.13 with minecraft:written_book[written_book_content={title:'Recorder Notes: Last Shift',author:'E. Vale',generation:0,pages:['I played the recordings together. The station bell, tower light, quarry sound and footsteps follow the same pattern: four sounds, a pause, then one more.','The fifth sound appears when no one is there. On playback, it comes from the room before anyone speaks. The recorder is receiving it, not making it.','The signal seems to come from the Hollow. I still cannot tell whether the Hollow is another place or a copy made from our records.']}] 1
setblock ~-8 ~-15 ~-8 minecraft:barrel[facing=north]
item replace block ~-8 ~-15 ~-8 container.13 with minecraft:written_book[written_book_content={title:'Recorder Notes: The Reply',author:'Ilyan Rook',generation:0,pages:['I asked the room to repeat the pattern. It did. I asked it to stop. It stopped. Then the fifth sound came from outside the room.','The voice repeated the four names on our crew list. Then it said a fifth name. I could not write it down. Each of us heard a different name, and none of those names belonged to anyone we could remember.','The maps, lights and voices point to the same thing. Something on the other side is learning our records as we make them.']}] 1
setblock ~8 ~-15 ~8 minecraft:barrel[facing=south]
item replace block ~8 ~-15 ~8 container.13 with minecraft:written_book[written_book_content={title:'Final Instructions',author:'E. Vale',generation:0,pages:['The first first ten places point to one idea: another record of this area is beside ours. We call it the Hollow. One map is dated before the survey began, but it already shows our ten sites. The record may be coming back from the Hollow before we write it.','The four notes belong to the four surveyors. The fifth space is not a missing name. It is the space the copy keeps trying to fill. The figure has no name because no one wrote one.','The receiver in the centre is the last recorder. Once all twenty-eight records are known, press its single stone button. The final door is held shut by the last block in its floor. Leave the fifth space empty.']}] 1

# Professionally finished architectural detailing.
