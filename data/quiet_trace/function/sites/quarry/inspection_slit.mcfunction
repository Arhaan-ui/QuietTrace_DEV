# Walk-safe viewing lens above the existing Line Zero rail.
# Clear only the narrow shaft through the cavern floor and gallery roof; the full glass floor tile prevents a fall.
fill ~-10 ~-7 ~0 ~-10 ~-4 ~0 minecraft:air
setblock ~-11 ~-3 ~0 minecraft:polished_blackstone
setblock ~-9 ~-3 ~0 minecraft:polished_blackstone
setblock ~-10 ~-3 ~-1 minecraft:polished_blackstone
setblock ~-10 ~-3 ~1 minecraft:polished_blackstone
setblock ~-10 ~-3 ~0 minecraft:light_gray_stained_glass
# The lamp sits outside the trolley's three-by-three travel corridor and is supported by the gallery roof.
setblock ~-10 ~-8 ~-2 minecraft:lantern[hanging=true]
# Read this from the approach side of the lens. The existing tuff retaining wall
# supports the sign; its face points across the glass toward the rail below.
setblock ~-11 ~-2 ~0 minecraft:dark_oak_wall_sign[facing=east]{is_waxed:1b,front_text:{has_glowing_text:1b,color:"yellow",messages:["LINE ZERO","LOOK THROUGH","GLASS BELOW",""]}}
