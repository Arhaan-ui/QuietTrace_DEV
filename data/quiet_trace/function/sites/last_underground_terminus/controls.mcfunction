# Retain the legacy lever, key, indicator and book datums. Mark the operating sequence in place.
fill ~-14 ~1 ~-10 ~-12 ~1 ~-8 minecraft:polished_andesite
setblock ~-13 ~2 ~-9 minecraft:lever[face=floor,facing=north,powered=false]
fill ~-13 ~2 ~-10 ~-13 ~3 ~-10 minecraft:tuff_bricks
setblock ~-13 ~3 ~-9 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["DESK 1","Pull lever","",""]}}
setblock ~-13 ~4 ~-10 minecraft:lantern
fill ~12 ~1 ~-10 ~14 ~1 ~-8 minecraft:polished_andesite
setblock ~13 ~2 ~-9 minecraft:lever[face=floor,facing=north,powered=false]
fill ~13 ~2 ~-10 ~13 ~3 ~-10 minecraft:tuff_bricks
setblock ~13 ~3 ~-9 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["DESK 2","Pull lever","",""]}}
setblock ~13 ~4 ~-10 minecraft:lantern
fill ~-14 ~1 ~8 ~-12 ~1 ~10 minecraft:polished_andesite
setblock ~-13 ~2 ~9 minecraft:lever[face=floor,facing=north,powered=false]
fill ~-13 ~2 ~8 ~-13 ~3 ~8 minecraft:tuff_bricks
setblock ~-13 ~3 ~9 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["DESK 3","Pull lever","",""]}}
setblock ~-13 ~4 ~8 minecraft:lantern
fill ~12 ~1 ~8 ~14 ~1 ~10 minecraft:polished_andesite
setblock ~13 ~2 ~9 minecraft:lever[face=floor,facing=north,powered=false]
fill ~13 ~2 ~8 ~13 ~3 ~8 minecraft:tuff_bricks
setblock ~13 ~3 ~9 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["DESK 4","Pull lever","",""]}}
setblock ~13 ~4 ~8 minecraft:lantern
fill ~-2 ~1 ~13 ~2 ~1 ~15 minecraft:polished_blackstone_bricks
setblock ~ ~2 ~14 minecraft:stone_button[face=floor,facing=north,powered=false]
fill ~ ~2 ~13 ~ ~3 ~13 minecraft:tuff_bricks
setblock ~ ~3 ~14 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["OPEN RETURN","Pull 4 levers","Press button","Follow exit sign"]}}
setblock ~ ~4 ~13 minecraft:lantern
setblock ~ ~3 ~-2 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~8 ~3 ~-13 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["SURFACE EXIT","Use ladder","",""]}}
setblock ~-23 ~1 ~-16 minecraft:barrel[facing=up]
item replace block ~-23 ~1 ~-16 container.13 with minecraft:written_book[written_book_content={"title":"Last Underground Timetable","author":"Ilyan Rook","generation":0,"pages":["Pull the four marked levers. Press OPEN RETURN. Follow the signs to the ladder.","I wanted the last contact closed so we could trace a way home. I see now what happens when the machine has to choose who gets the ticket.","I took the bridge out myself. I made Vale watch me do it. I am writing this down because he remembers doing it for me."]}] 1
