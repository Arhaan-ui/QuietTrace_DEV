# SITE 10 - THE LISTENING PLACE
summon minecraft:marker ~ ~ ~ {Tags:["qt_site","qt_listening"]}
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
setblock ~-4 ~-15 ~0 minecraft:sculk
setblock ~-4 ~-14 ~0 minecraft:lantern[hanging=false]
setblock ~4 ~-15 ~0 minecraft:sculk
setblock ~4 ~-14 ~0 minecraft:lantern[hanging=false]
setblock ~0 ~-15 ~-4 minecraft:sculk
setblock ~0 ~-14 ~-4 minecraft:lantern[hanging=false]
setblock ~0 ~-15 ~4 minecraft:sculk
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
setblock ~4 ~-15 ~2 minecraft:sculk
setblock ~4 ~-14 ~2 minecraft:lantern[hanging=false]
setblock ~0 ~-15 ~9 minecraft:barrel[facing=up]
function quiet_trace:sites/details/ultra_listening
function quiet_trace:sites/details/interaction_listening
item replace block ~0 ~-15 ~9 container.13 with minecraft:written_book[written_book_content={"title":"Last Shift","author":"E. Vale","generation":0,"pages":["I asked Rook for silence after the four marks. He says the contact must be closed for the test.","He has a point. But the last test copied a correction I whispered. I am less sure what we are testing."]}] 1
setblock ~-8 ~-15 ~-8 minecraft:barrel[facing=north]
item replace block ~-8 ~-15 ~-8 container.13 with minecraft:written_book[written_book_content={"title":"Open Contact","author":"Ilyan Rook","generation":0,"pages":["Close the circuit and we can follow the signal. If we can trace it, we can get our own words back.","Vale took the bridge out. I found another in my pocket. It was filed to fit. I have not fitted it."]}] 1
setblock ~8 ~-15 ~8 minecraft:barrel[facing=south]
item replace block ~8 ~-15 ~8 container.13 with minecraft:written_book[written_book_content={"title":"Alcove Card","author":"E. Vale","generation":0,"pages":["Press the button by each alcove. There are four. Any order works. Leave the centre clear.","This room only compares the signals. The closing receiver is at Last Survey Gate. Our next stop is the Junction. Come in from the north."]}] 1

# Professionally finished architectural detailing.
# Public threshold: supported plates open the iron door from either side.
fill ~-2 ~0 ~6 ~2 ~0 ~8 minecraft:polished_deepslate
fill ~-1 ~1 ~6 ~1 ~3 ~8 minecraft:air
setblock ~0 ~0 ~4 minecraft:polished_deepslate
setblock ~0 ~1 ~4 minecraft:stone_pressure_plate[powered=false]
setblock ~0 ~1 ~6 minecraft:stone_pressure_plate[powered=false]
fill ~-1 ~-1 ~9 ~1 ~-1 ~9 minecraft:stone_bricks
fill ~-2 ~1 ~5 ~-2 ~3 ~5 minecraft:deepslate_bricks
fill ~2 ~1 ~5 ~2 ~3 ~5 minecraft:deepslate_bricks
setblock ~-2 ~1 ~6 minecraft:stone_bricks
setblock ~2 ~1 ~6 minecraft:stone_bricks
setblock ~-2 ~2 ~6 minecraft:lantern[hanging=false]
setblock ~2 ~2 ~6 minecraft:lantern[hanging=false]
function quiet_trace:sites/listening/wayfinding
