# FIELD RECORDER — a single raised key on a note-block plinth at the cabin's open centre.
setblock ~0 ~1 ~0 minecraft:note_block[instrument=harp,note=5,powered=false]
setblock ~0 ~2 ~0 minecraft:stone_button[face=floor,facing=north,powered=false]
setblock ~-1 ~1 ~0 minecraft:polished_deepslate
setblock ~1 ~1 ~0 minecraft:polished_deepslate
setblock ~-1 ~2 ~0 minecraft:lantern[hanging=false]
setblock ~1 ~2 ~0 minecraft:lantern[hanging=false]

# Twin recorder lamps are dark until the raised key is pressed.
setblock ~-2 ~1 ~0 minecraft:oxidized_copper_bulb[lit=false,powered=false]
setblock ~2 ~1 ~0 minecraft:oxidized_copper_bulb[lit=false,powered=false]
