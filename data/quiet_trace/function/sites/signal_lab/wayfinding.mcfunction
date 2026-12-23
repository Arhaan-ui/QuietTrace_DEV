# Keep the control order visible from the east side of the three control plinths.
setblock ~12 ~1 ~8 minecraft:dark_oak_sign[rotation=0]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["ORDER","Short > medium","Then long","South key to confirm"]}}
# Name each otherwise identical floor key on the backplate above and behind it.
# The labels face the south approach; the buttons remain clear and reachable.
setblock ~-8 ~2 ~7 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["1 / SHORT","First control","Tap once","Then medium"]}}
setblock ~0 ~2 ~7 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["2 / MEDIUM","After short","Tap once","Then long"]}}
setblock ~8 ~2 ~7 minecraft:dark_oak_wall_sign[facing=south]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["3 / LONG","After medium","Tap once","South key"]}}
# A separate plaque sits beside the confirmation key, not in the button approach.
setblock ~3 ~1 ~13 minecraft:dark_oak_sign[rotation=4]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["CONFIRM","After all 3","Press once","Check the lamps"]}}
