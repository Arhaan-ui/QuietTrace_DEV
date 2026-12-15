# West call pedestal. One stone button summons or retrieves an empty works trolley. With a rider it starts the trial.
fill ~-23 ~-12 ~-3 ~-19 ~-10 ~-3 minecraft:deepslate_bricks
fill ~-23 ~-10 ~-3 ~-19 ~-10 ~-3 minecraft:waxed_weathered_cut_copper
setblock ~-21 ~-11 ~-3 minecraft:gold_block
setblock ~-21 ~-11 ~-2 minecraft:stone_button[face=wall,facing=south]
setblock ~-20 ~-11 ~-2 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["CALL / START","Press to call","Board cart","Press again"]}}
setblock ~-22 ~-11 ~-2 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["Stay seated","Face east","Red brake","at stop"]}}
setblock ~-20 ~-11 ~-4 minecraft:dark_oak_wall_sign[facing=north]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["BOARD HERE","Gold console","beyond wall",""]}}
setblock ~-23 ~-12 ~-5 minecraft:barrel[facing=up]
item replace block ~-23 ~-12 ~-5 container.13 with minecraft:written_book[written_book_content={title:"Maintainer Card",author:"Mara Bell",generation:0,pages:["The gold key calls an empty trolley. Sit in it. Press the key again. Face east. Four lamps will come on. Stay seated when the car stops.","Wait for the return signal, then press the stone brake on the red panel. You or a friend can press it. Stay seated until the car reaches the bay.","No car, a missed stop or a broken run? Get out and follow the yellow edge back here. The gold key brings the empty car home."]}] 1

# Instrument bridge. The back of the fourth register is visible from the glazed service room.
fill ~-13 ~-12 ~3 ~11 ~-12 ~3 minecraft:deepslate_bricks
fill ~-13 ~-11 ~3 ~11 ~-10 ~3 minecraft:light_gray_stained_glass
fill ~-13 ~-9 ~3 ~11 ~-9 ~3 minecraft:dark_oak_log[axis=x]
fill ~-12 ~-12 ~3 ~-12 ~-9 ~3 minecraft:stripped_spruce_log
fill ~-3 ~-12 ~3 ~-3 ~-9 ~3 minecraft:stripped_spruce_log
fill ~9 ~-12 ~3 ~9 ~-9 ~3 minecraft:stripped_spruce_log
setblock ~-11 ~-12 ~5 minecraft:cartography_table
setblock ~-11 ~-11 ~5 minecraft:flower_pot
setblock ~-7 ~-12 ~5 minecraft:cartography_table
setblock ~-7 ~-11 ~5 minecraft:flower_pot
setblock ~-3 ~-12 ~5 minecraft:cartography_table
setblock ~-3 ~-11 ~5 minecraft:flower_pot
setblock ~1 ~-12 ~5 minecraft:cartography_table
setblock ~1 ~-11 ~5 minecraft:flower_pot
setblock ~6 ~-12 ~5 minecraft:loom[facing=north]
setblock ~7 ~-12 ~5 minecraft:bookshelf
setblock ~10 ~-12 ~5 minecraft:barrel[facing=up]
item replace block ~10 ~-12 ~5 container.13 with minecraft:written_book[written_book_content={title:"Carbon Roll",author:"Ada Dyer",generation:0,pages:["Rook says the carriage makes a mark for every wheel. The clerk says it is one for every operator. I put an empty car through. Four marks.","This strip is from the other side of the glass. It shows four marks and the dent where I rested my hand to read them. I was still on the platform."]}] 1
fill ~-12 ~-8 ~4 ~10 ~-8 ~4 minecraft:dark_oak_log[axis=x]
setblock ~-7 ~-9 ~4 minecraft:lantern[hanging=true]
setblock ~6 ~-9 ~4 minecraft:lantern[hanging=true]

# Brake board, sacrificial buffer and inspection window into the sealed extension.
fill ~16 ~-12 ~-3 ~20 ~-10 ~-3 minecraft:red_terracotta
fill ~16 ~-10 ~-3 ~20 ~-10 ~-3 minecraft:red_concrete
setblock ~18 ~-11 ~-3 minecraft:red_concrete
setblock ~18 ~-11 ~-2 minecraft:stone_button[face=wall,facing=south]
setblock ~17 ~-11 ~-2 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["BRAKE >","After signal","Stay seated",""]}}
setblock ~19 ~-11 ~-2 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["< BRAKE","Service bay","Keep clear",""]}}
setblock ~18 ~-11 ~-4 minecraft:dark_oak_wall_sign[facing=north]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["CREW BRAKE","Red panel","on track side",""]}}
setblock ~18 ~-10 ~-3 minecraft:sea_lantern
fill ~23 ~-12 ~-2 ~23 ~-10 ~-2 minecraft:deepslate_bricks
setblock ~22 ~-11 ~-2 minecraft:dark_oak_wall_sign[facing=west]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["END OF LINE","BUFFER","Use brake","to divert"]}}
fill ~24 ~-10 ~-1 ~24 ~-9 ~1 minecraft:light_gray_stained_glass
setblock ~25 ~-12 ~0 minecraft:chiseled_deepslate

# Four occupied channels, a blank aperture and a short length of disconnected conduit.
setblock ~18 ~-11 ~13 minecraft:waxed_exposed_copper_bulb[lit=true]
setblock ~18 ~-12 ~13 minecraft:chiseled_tuff
setblock ~19 ~-11 ~13 minecraft:waxed_exposed_copper_bulb[lit=true]
setblock ~19 ~-12 ~13 minecraft:chiseled_tuff
setblock ~20 ~-11 ~13 minecraft:waxed_exposed_copper_bulb[lit=true]
setblock ~20 ~-12 ~13 minecraft:chiseled_tuff
setblock ~21 ~-11 ~13 minecraft:waxed_exposed_copper_bulb[lit=true]
setblock ~21 ~-12 ~13 minecraft:chiseled_tuff
fill ~22 ~-12 ~13 ~22 ~-10 ~13 minecraft:black_concrete
fill ~17 ~-8 ~8 ~25 ~-8 ~8 minecraft:dark_oak_log[axis=x]
setblock ~18 ~-9 ~8 minecraft:soul_lantern[hanging=true]
setblock ~24 ~-9 ~8 minecraft:lantern[hanging=true]
fill ~24 ~-12 ~6 ~24 ~-10 ~6 minecraft:deepslate_bricks
setblock ~23 ~-11 ~6 minecraft:dark_oak_wall_sign[facing=west]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["SERVICE BAY","Wait for stop","Dismount","Walk back"]}}
setblock ~23 ~-12 ~11 minecraft:barrel[facing=up]
item replace block ~23 ~-12 ~11 container.13 with minecraft:written_book[written_book_content={title:"Receiver Copy",author:"E. Vale",generation:0,pages:["I have checked the die. There are four punches. The space after them was never cut.","The paper is warm. It shows the pressure of a thumb. Dyer thinks it is hers. I recognise the scar. I have kept my hand in my pocket ever since.","Take the yellow walk back to the ladder. Our next work is at Low Water Station, west and south of the lift."]}] 1
fill ~17 ~-12 ~10 ~17 ~-10 ~10 minecraft:stripped_spruce_log
setblock ~17 ~-11 ~10 minecraft:waxed_weathered_cut_copper
setblock ~18 ~-12 ~10 minecraft:barrel
setblock ~18 ~-11 ~10 minecraft:lantern
