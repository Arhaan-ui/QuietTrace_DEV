# Brick winding house. Three matching cages share a cable well behind glass. Solid landing decks remain in place during transfer.
fill ~5 ~0 ~-16 ~27 ~23 ~-4 minecraft:deepslate_bricks hollow
fill ~6 ~23 ~-15 ~26 ~23 ~-5 minecraft:deepslate_tiles
fill ~5 ~3 ~-14 ~5 ~9 ~-6 minecraft:light_gray_stained_glass
fill ~5 ~1 ~-10 ~5 ~3 ~-8 minecraft:air
fill ~6 ~1 ~-4 ~13 ~4 ~-4 minecraft:air
fill ~6 ~5 ~-4 ~13 ~5 ~-4 minecraft:dark_oak_log[axis=x]
fill ~6 ~6 ~-4 ~21 ~9 ~-4 minecraft:light_gray_stained_glass
fill ~14 ~0 ~-13 ~22 ~22 ~-5 minecraft:polished_blackstone_bricks hollow
fill ~14 ~1 ~-5 ~22 ~20 ~-5 minecraft:light_gray_stained_glass
fill ~14 ~1 ~-4 ~22 ~9 ~-4 minecraft:light_gray_stained_glass
fill ~14 ~1 ~-13 ~14 ~22 ~-13 minecraft:polished_basalt[axis=y]
fill ~14 ~1 ~-5 ~14 ~22 ~-5 minecraft:polished_basalt[axis=y]
fill ~22 ~1 ~-13 ~22 ~22 ~-13 minecraft:polished_basalt[axis=y]
fill ~22 ~1 ~-5 ~22 ~22 ~-5 minecraft:polished_basalt[axis=y]
fill ~8 ~1 ~-13 ~8 ~19 ~-6 minecraft:light_gray_stained_glass

# Service level 0
fill ~6 ~0 ~-15 ~13 ~0 ~-5 minecraft:polished_andesite
fill ~6 ~0 ~-13 ~7 ~0 ~-6 minecraft:air
fill ~6 ~0 ~-15 ~13 ~0 ~-14 minecraft:spruce_planks
fill ~9 ~0 ~-9 ~15 ~0 ~-9 minecraft:yellow_terracotta
fill ~9 ~5 ~-15 ~9 ~5 ~-5 minecraft:dark_oak_log[axis=z]
setblock ~9 ~4 ~-14 minecraft:lantern[hanging=true]
setblock ~9 ~4 ~-6 minecraft:lantern[hanging=true]
fill ~14 ~0 ~-13 ~22 ~0 ~-5 minecraft:polished_blackstone
fill ~16 ~0 ~-11 ~20 ~0 ~-7 minecraft:waxed_cut_copper
fill ~14 ~1 ~-10 ~14 ~3 ~-8 minecraft:air
fill ~14 ~4 ~-10 ~14 ~4 ~-8 minecraft:waxed_oxidized_cut_copper
fill ~22 ~1 ~-12 ~22 ~4 ~-6 minecraft:light_gray_stained_glass
fill ~16 ~6 ~-12 ~20 ~6 ~-6 minecraft:waxed_weathered_cut_copper
fill ~15 ~5 ~-11 ~21 ~5 ~-11 minecraft:dark_oak_log[axis=x]
fill ~15 ~5 ~-7 ~21 ~5 ~-7 minecraft:dark_oak_log[axis=x]
setblock ~16 ~4 ~-11 minecraft:lantern[hanging=true]
setblock ~20 ~4 ~-7 minecraft:lantern[hanging=true]
setblock ~18 ~3 ~-13 minecraft:waxed_exposed_copper_bulb[lit=true]
setblock ~18 ~2 ~-13 minecraft:gold_block
setblock ~18 ~2 ~-12 minecraft:stone_button[face=wall,facing=south]
setblock ~17 ~2 ~-12 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["LIFT UP","Stand on","copper","Press --->"]}}
setblock ~19 ~2 ~-12 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["Next stop","Move to teal","together or","ride down"]}}
setblock ~14 ~2 ~-6 minecraft:gold_block
setblock ~13 ~2 ~-6 minecraft:lever[face=wall,facing=west]
setblock ~13 ~2 ~-7 minecraft:dark_oak_wall_sign[facing=west]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["LOW BRAKE","Pull down","to release","Other upstairs"]}}

# Service level 8
fill ~6 ~8 ~-15 ~13 ~8 ~-5 minecraft:polished_andesite
fill ~6 ~8 ~-13 ~7 ~8 ~-6 minecraft:air
fill ~6 ~8 ~-15 ~13 ~8 ~-14 minecraft:spruce_planks
fill ~9 ~8 ~-9 ~15 ~8 ~-9 minecraft:yellow_terracotta
fill ~11 ~8 ~-13 ~11 ~19 ~-6 minecraft:light_gray_stained_glass
setblock ~9 ~11 ~-16 minecraft:sea_lantern
setblock ~11 ~12 ~-6 minecraft:sea_lantern
fill ~14 ~8 ~-13 ~22 ~8 ~-5 minecraft:polished_blackstone
fill ~16 ~8 ~-11 ~20 ~8 ~-7 minecraft:waxed_cut_copper
fill ~14 ~9 ~-10 ~14 ~11 ~-8 minecraft:air
fill ~14 ~12 ~-10 ~14 ~12 ~-8 minecraft:waxed_oxidized_cut_copper
fill ~22 ~9 ~-12 ~22 ~12 ~-6 minecraft:light_gray_stained_glass
fill ~16 ~14 ~-12 ~20 ~14 ~-6 minecraft:waxed_weathered_cut_copper
fill ~15 ~13 ~-11 ~21 ~13 ~-11 minecraft:dark_oak_log[axis=x]
fill ~15 ~13 ~-7 ~21 ~13 ~-7 minecraft:dark_oak_log[axis=x]
setblock ~16 ~12 ~-11 minecraft:lantern[hanging=true]
setblock ~20 ~12 ~-7 minecraft:lantern[hanging=true]
setblock ~18 ~11 ~-13 minecraft:waxed_exposed_copper_bulb[lit=false]
setblock ~18 ~10 ~-13 minecraft:waxed_oxidized_cut_copper
fill ~16 ~8 ~-11 ~17 ~8 ~-7 minecraft:waxed_oxidized_cut_copper
setblock ~18 ~10 ~-12 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"cyan",messages:["OVERLOAD","All riders","stand on teal","2 seconds"]}}
setblock ~21 ~9 ~-6 minecraft:barrel
setblock ~21 ~10 ~-6 minecraft:white_carpet
setblock ~12 ~8 ~-12 minecraft:red_concrete
setblock ~12 ~9 ~-14 minecraft:polished_blackstone_bricks
setblock ~12 ~10 ~-14 minecraft:red_terracotta
setblock ~12 ~10 ~-13 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"white",messages:["RETURN","Step on red","to go down","at any time"]}}

# Service level 16
fill ~6 ~16 ~-15 ~13 ~16 ~-5 minecraft:polished_andesite
fill ~9 ~16 ~-13 ~10 ~16 ~-6 minecraft:air
fill ~6 ~16 ~-15 ~13 ~16 ~-14 minecraft:spruce_planks
fill ~12 ~16 ~-9 ~15 ~16 ~-9 minecraft:yellow_terracotta
fill ~9 ~21 ~-15 ~9 ~21 ~-5 minecraft:dark_oak_log[axis=z]
setblock ~9 ~20 ~-14 minecraft:lantern[hanging=true]
setblock ~9 ~20 ~-6 minecraft:lantern[hanging=true]
fill ~14 ~16 ~-13 ~22 ~16 ~-5 minecraft:polished_blackstone
fill ~16 ~16 ~-11 ~20 ~16 ~-7 minecraft:waxed_cut_copper
fill ~14 ~17 ~-10 ~14 ~19 ~-8 minecraft:air
fill ~14 ~20 ~-10 ~14 ~20 ~-8 minecraft:waxed_oxidized_cut_copper
fill ~22 ~17 ~-12 ~22 ~20 ~-6 minecraft:light_gray_stained_glass
fill ~16 ~22 ~-12 ~20 ~22 ~-6 minecraft:waxed_weathered_cut_copper
fill ~15 ~21 ~-11 ~21 ~21 ~-11 minecraft:dark_oak_log[axis=x]
fill ~15 ~21 ~-7 ~21 ~21 ~-7 minecraft:dark_oak_log[axis=x]
setblock ~16 ~20 ~-11 minecraft:lantern[hanging=true]
setblock ~20 ~20 ~-7 minecraft:lantern[hanging=true]
setblock ~18 ~19 ~-13 minecraft:waxed_exposed_copper_bulb[lit=false]
setblock ~18 ~18 ~-13 minecraft:gold_block
setblock ~18 ~18 ~-12 minecraft:stone_button[face=wall,facing=south]
setblock ~17 ~18 ~-12 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["TOP STOP","Riders press","to log arrival","--->"]}}
setblock ~19 ~18 ~-12 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["East gate","opens below","Red pad","to go down"]}}
setblock ~14 ~18 ~-6 minecraft:gold_block
setblock ~13 ~18 ~-6 minecraft:lever[face=wall,facing=west]
setblock ~13 ~18 ~-7 minecraft:dark_oak_wall_sign[facing=west]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["HIGH BRAKE","Pull down","to release","Return below"]}}
setblock ~12 ~16 ~-12 minecraft:red_concrete
setblock ~12 ~17 ~-14 minecraft:polished_blackstone_bricks
setblock ~12 ~18 ~-14 minecraft:red_terracotta
setblock ~12 ~18 ~-13 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"white",messages:["RETURN","Step on red","to go down","at any time"]}}

# Enclosed two-wide service stair. The northern turn meets the load-balancing deck.
fill ~6 ~0 ~-13 ~7 ~0 ~-6 minecraft:deepslate_bricks
fill ~6 ~0 ~-6 ~7 ~0 ~-6 minecraft:polished_blackstone_bricks
fill ~6 ~1 ~-6 ~7 ~1 ~-6 minecraft:polished_andesite_stairs[facing=north]
fill ~9 ~8 ~-13 ~10 ~8 ~-13 minecraft:polished_blackstone_bricks
fill ~9 ~9 ~-13 ~10 ~9 ~-13 minecraft:polished_andesite_stairs[facing=south]
fill ~6 ~1 ~-7 ~7 ~1 ~-7 minecraft:polished_blackstone_bricks
fill ~6 ~2 ~-7 ~7 ~2 ~-7 minecraft:polished_andesite_stairs[facing=north]
fill ~9 ~9 ~-12 ~10 ~9 ~-12 minecraft:polished_blackstone_bricks
fill ~9 ~10 ~-12 ~10 ~10 ~-12 minecraft:polished_andesite_stairs[facing=south]
fill ~6 ~2 ~-8 ~7 ~2 ~-8 minecraft:polished_blackstone_bricks
fill ~6 ~3 ~-8 ~7 ~3 ~-8 minecraft:polished_andesite_stairs[facing=north]
fill ~9 ~10 ~-11 ~10 ~10 ~-11 minecraft:polished_blackstone_bricks
fill ~9 ~11 ~-11 ~10 ~11 ~-11 minecraft:polished_andesite_stairs[facing=south]
fill ~6 ~3 ~-9 ~7 ~3 ~-9 minecraft:polished_blackstone_bricks
fill ~6 ~4 ~-9 ~7 ~4 ~-9 minecraft:polished_andesite_stairs[facing=north]
fill ~9 ~11 ~-10 ~10 ~11 ~-10 minecraft:polished_blackstone_bricks
fill ~9 ~12 ~-10 ~10 ~12 ~-10 minecraft:polished_andesite_stairs[facing=south]
fill ~6 ~4 ~-10 ~7 ~4 ~-10 minecraft:polished_blackstone_bricks
fill ~6 ~5 ~-10 ~7 ~5 ~-10 minecraft:polished_andesite_stairs[facing=north]
fill ~9 ~12 ~-9 ~10 ~12 ~-9 minecraft:polished_blackstone_bricks
fill ~9 ~13 ~-9 ~10 ~13 ~-9 minecraft:polished_andesite_stairs[facing=south]
fill ~6 ~5 ~-11 ~7 ~5 ~-11 minecraft:polished_blackstone_bricks
fill ~6 ~6 ~-11 ~7 ~6 ~-11 minecraft:polished_andesite_stairs[facing=north]
fill ~9 ~13 ~-8 ~10 ~13 ~-8 minecraft:polished_blackstone_bricks
fill ~9 ~14 ~-8 ~10 ~14 ~-8 minecraft:polished_andesite_stairs[facing=south]
fill ~6 ~6 ~-12 ~7 ~6 ~-12 minecraft:polished_blackstone_bricks
fill ~6 ~7 ~-12 ~7 ~7 ~-12 minecraft:polished_andesite_stairs[facing=north]
fill ~9 ~14 ~-7 ~10 ~14 ~-7 minecraft:polished_blackstone_bricks
fill ~9 ~15 ~-7 ~10 ~15 ~-7 minecraft:polished_andesite_stairs[facing=south]
fill ~6 ~7 ~-13 ~7 ~7 ~-13 minecraft:polished_blackstone_bricks
fill ~6 ~8 ~-13 ~7 ~8 ~-13 minecraft:polished_andesite_stairs[facing=north]
fill ~9 ~15 ~-6 ~10 ~15 ~-6 minecraft:polished_blackstone_bricks
fill ~9 ~16 ~-6 ~10 ~16 ~-6 minecraft:polished_andesite_stairs[facing=south]
fill ~6 ~9 ~-5 ~7 ~10 ~-5 minecraft:iron_bars
fill ~9 ~17 ~-14 ~10 ~18 ~-14 minecraft:iron_bars
fill ~6 ~1 ~-14 ~7 ~2 ~-14 minecraft:iron_bars
setblock ~8 ~2 ~-5 minecraft:polished_blackstone_bricks
setblock ~8 ~1 ~-5 minecraft:polished_blackstone_bricks
setblock ~8 ~2 ~-4 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["STAIRS","High brake","at the top","Low here -->"]}}
setblock ~13 ~1 ~-5 minecraft:polished_blackstone_bricks
setblock ~13 ~2 ~-5 minecraft:polished_blackstone_bricks
setblock ~13 ~2 ~-4 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["1 Both brakes","2 Board car","3 Press gold","4 Team on teal"]}}
setblock ~11 ~1 ~-11 minecraft:barrel[facing=up]
item replace block ~11 ~1 ~-11 container.13 with minecraft:written_book[written_book_content={title:"Brake Order",author:"Ilyan Rook",generation:0,pages:["Pull both brake levers down. The high one is up two flights. Come back down. Board the copper floor together and press the gold panel.","The middle stop is not on the dial. If the car sticks, all riders stand on the teal strip for two seconds. If time runs out, use red to go down.","At the top, press gold to log the trip. Red takes you home. I left my chalk on the middle box. There is no middle box."]}] 1
setblock ~7 ~17 ~-11 minecraft:barrel[facing=up]
item replace block ~7 ~17 ~-11 container.13 with minecraft:written_book[written_book_content={title:"Upper Landing",author:"E. Vale",generation:0,pages:["At 6.12 Bell set a box on the scale below. I had already drawn the cross on the slip at 6.10. I can show her both times.","She says she went upstairs and found the desk empty. I was sitting here. I heard her try the door. I put my foot against it.","A second slip slid through the slot. In my own hand I had asked her to let me out. Take both slips east to the Signal Laboratory."]}] 1
setblock ~7 ~17 ~-12 minecraft:spruce_planks
setblock ~7 ~18 ~-12 minecraft:lantern
setblock ~6 ~17 ~-11 minecraft:spruce_stairs[facing=west]

# Counterweight bay. Four iron ropes and the vacant fifth bearing are visible at eye level behind the cage wall.
fill ~23 ~0 ~-14 ~26 ~0 ~-5 minecraft:deepslate_tiles
fill ~23 ~21 ~-13 ~26 ~21 ~-5 minecraft:dark_oak_log[axis=z]
fill ~23 ~1 ~-13 ~26 ~20 ~-13 minecraft:polished_blackstone_bricks
fill ~23 ~1 ~-5 ~26 ~20 ~-5 minecraft:polished_blackstone_bricks
fill ~23 ~19 ~-11 ~26 ~19 ~-11 minecraft:polished_basalt[axis=x]
fill ~24 ~1 ~-11 ~24 ~18 ~-11 minecraft:iron_chain[axis=y]
setblock ~23 ~19 ~-11 minecraft:waxed_cut_copper
setblock ~25 ~19 ~-11 minecraft:iron_block
fill ~23 ~19 ~-10 ~26 ~19 ~-10 minecraft:polished_basalt[axis=x]
fill ~24 ~1 ~-10 ~24 ~18 ~-10 minecraft:iron_chain[axis=y]
setblock ~23 ~19 ~-10 minecraft:waxed_cut_copper
setblock ~25 ~19 ~-10 minecraft:iron_block
fill ~23 ~19 ~-8 ~26 ~19 ~-8 minecraft:polished_basalt[axis=x]
fill ~24 ~1 ~-8 ~24 ~18 ~-8 minecraft:iron_chain[axis=y]
setblock ~23 ~19 ~-8 minecraft:waxed_cut_copper
setblock ~25 ~19 ~-8 minecraft:iron_block
fill ~23 ~19 ~-7 ~26 ~19 ~-7 minecraft:polished_basalt[axis=x]
fill ~24 ~1 ~-7 ~24 ~18 ~-7 minecraft:iron_chain[axis=y]
setblock ~23 ~19 ~-7 minecraft:waxed_cut_copper
setblock ~25 ~19 ~-7 minecraft:iron_block
setblock ~23 ~19 ~-9 minecraft:chiseled_tuff
fill ~24 ~13 ~-11 ~24 ~15 ~-7 minecraft:waxed_oxidized_cut_copper
fill ~26 ~1 ~-11 ~26 ~1 ~-7 minecraft:polished_blackstone_bricks
setblock ~26 ~2 ~-11 minecraft:waxed_exposed_copper_bulb[lit=true]
setblock ~26 ~2 ~-10 minecraft:waxed_exposed_copper_bulb[lit=true]
setblock ~26 ~2 ~-8 minecraft:waxed_exposed_copper_bulb[lit=true]
setblock ~26 ~2 ~-7 minecraft:waxed_exposed_copper_bulb[lit=true]
setblock ~26 ~2 ~-9 minecraft:black_concrete
fill ~26 ~9 ~-11 ~26 ~9 ~-7 minecraft:polished_blackstone_bricks
setblock ~26 ~10 ~-11 minecraft:waxed_exposed_copper_bulb[lit=true]
setblock ~26 ~10 ~-10 minecraft:waxed_exposed_copper_bulb[lit=true]
setblock ~26 ~10 ~-8 minecraft:waxed_exposed_copper_bulb[lit=true]
setblock ~26 ~10 ~-7 minecraft:waxed_exposed_copper_bulb[lit=true]
setblock ~26 ~10 ~-9 minecraft:black_concrete
fill ~26 ~17 ~-11 ~26 ~17 ~-7 minecraft:polished_blackstone_bricks
setblock ~26 ~18 ~-11 minecraft:waxed_exposed_copper_bulb[lit=true]
setblock ~26 ~18 ~-10 minecraft:waxed_exposed_copper_bulb[lit=true]
setblock ~26 ~18 ~-8 minecraft:waxed_exposed_copper_bulb[lit=true]
setblock ~26 ~18 ~-7 minecraft:waxed_exposed_copper_bulb[lit=true]
setblock ~26 ~18 ~-9 minecraft:black_concrete
