# Place the chart instruction off the central rail and aisle sightline.
setblock ~-7 ~1 ~5 minecraft:dark_oak_sign[rotation=0]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["READ FOUR CHARTS","Bedside keys","Any order","Then recorder"]}}
# Identify each bedside key at its own chart plinth. The plaques face into the ward aisle.
setblock ~-13 ~2 ~-11 minecraft:dark_oak_sign[rotation=12]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["NW CHART","Press key once","Any order","Then recorder"]}}
setblock ~13 ~2 ~-11 minecraft:dark_oak_sign[rotation=4]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["NE CHART","Press key once","Any order","Then recorder"]}}
setblock ~-13 ~2 ~9 minecraft:dark_oak_sign[rotation=12]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["SW CHART","Press key once","Any order","Then recorder"]}}
setblock ~13 ~2 ~9 minecraft:dark_oak_sign[rotation=4]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["SE CHART","Press key once","Any order","Then recorder"]}}
# Mark the separate recorder key from its side without covering the approach.
setblock ~3 ~1 ~14 minecraft:dark_oak_sign[rotation=4]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["RECORDER KEY","After four charts","Press once","East gate opens"]}}
