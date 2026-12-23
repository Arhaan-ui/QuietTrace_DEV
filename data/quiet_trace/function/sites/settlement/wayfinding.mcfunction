# Mark the real hatch and its lower key without changing the contained well or hidden-room trigger.
setblock ~2 ~2 ~1 minecraft:dark_oak_sign[rotation=0]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["WELL ACCESS","Iron hatch by rim","Ladder below","Close it after"]}}
setblock ~-2 ~-10 ~-4 minecraft:polished_deepslate
setblock ~-2 ~-9 ~-4 minecraft:dark_oak_sign[rotation=8]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["LOW KEY","By dark window","Press once","Look through"]}}
