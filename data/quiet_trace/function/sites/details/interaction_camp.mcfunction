# MAP COMPARISON SHUTTERS — two hand controls sit beside the cartography deck.
setblock ~13 ~0 ~1 minecraft:spruce_planks
setblock ~16 ~0 ~1 minecraft:spruce_planks
setblock ~13 ~1 ~1 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~16 ~1 ~1 minecraft:lever[face=floor,facing=north,powered=false]
setblock ~14 ~0 ~1 minecraft:spruce_planks
setblock ~14 ~1 ~1 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~15 ~0 ~1 minecraft:spruce_planks
setblock ~15 ~1 ~1 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~14 ~1 ~2 minecraft:spruce_sign[rotation=8,waterlogged=false]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["MAP TEST","SET BOTH LEVERS","WATCH TWO LAMPS","FOR RESPONSE"]},back_text:{has_glowing_text:1b,color:"yellow",messages:["MAP TEST","SET BOTH LEVERS","WATCH TWO LAMPS","FOR RESPONSE"]}}
# Ground-level direction post points arriving players to the summit controls.
setblock ~10 ~0 ~-4 minecraft:stripped_spruce_log[axis=y]
setblock ~10 ~1 ~-4 minecraft:dark_oak_sign[rotation=8,waterlogged=false]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["MAP DECK","Ladder inside mast","Set both levers","Watch two lamps"]},back_text:{has_glowing_text:1b,color:"yellow",messages:["MAP DECK","Ladder inside mast","Set both levers","Watch two lamps"]}}
