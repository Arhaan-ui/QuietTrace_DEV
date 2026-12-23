# Put the canonical warning at the actual split and distinguish the rail from
# the west service loop without giving the return branch progression behavior.
setblock ~8 ~2 ~-4 minecraft:dark_oak_sign[rotation=8]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["DONT turn left.","Rail continues","Take east line","Past the door"]}}
setblock ~-8 ~2 ~-4 minecraft:dark_oak_sign[rotation=8]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["RIGHT BRANCH","Service walk","Loops back here","No line beyond"]}}
