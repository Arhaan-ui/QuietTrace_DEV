# Twin north inlets carry water from the paired sluice housings into the basin.
# A dry cap protects the two channels at their upstream ends.
fill ~-6 ~-2 ~-11 ~-4 ~-2 ~-8 minecraft:polished_deepslate
fill ~4 ~-2 ~-11 ~6 ~-2 ~-8 minecraft:polished_deepslate
fill ~-6 ~-1 ~-12 ~-4 ~-1 ~-12 minecraft:deepslate_bricks
fill ~4 ~-1 ~-12 ~6 ~-1 ~-12 minecraft:deepslate_bricks
fill ~-6 ~-1 ~-11 ~-6 ~-1 ~-9 minecraft:deepslate_bricks
fill ~-4 ~-1 ~-11 ~-4 ~-1 ~-9 minecraft:deepslate_bricks
fill ~4 ~-1 ~-11 ~4 ~-1 ~-9 minecraft:deepslate_bricks
fill ~6 ~-1 ~-11 ~6 ~-1 ~-9 minecraft:deepslate_bricks
# The channels discharge directly into the existing basin at z=-8.
fill ~-5 ~-1 ~-11 ~-5 ~-1 ~-9 minecraft:water[level=0]
fill ~5 ~-1 ~-11 ~5 ~-1 ~-9 minecraft:water[level=0]
setblock ~-5 ~-1 ~-8 minecraft:water[level=0]
setblock ~5 ~-1 ~-8 minecraft:water[level=0]
# Glazed inspection covers keep both channels visible and the approach walkable.
fill ~-5 ~0 ~-11 ~-5 ~0 ~-8 minecraft:light_gray_stained_glass
fill ~5 ~0 ~-11 ~5 ~0 ~-8 minecraft:light_gray_stained_glass

# White datum columns are backed into the basin wall as water-level references.
fill ~-10 ~1 ~-1 ~-10 ~3 ~1 minecraft:polished_deepslate
fill ~-9 ~1 ~-1 ~-9 ~3 ~1 minecraft:white_concrete
fill ~10 ~1 ~-1 ~10 ~3 ~1 minecraft:polished_deepslate
fill ~9 ~1 ~-1 ~9 ~3 ~1 minecraft:white_concrete

# A raised, supported grate crosses the basin and joins the two dry walks.
fill ~-6 ~-2 ~2 ~-6 ~-1 ~2 minecraft:polished_deepslate
fill ~6 ~-2 ~2 ~6 ~-1 ~2 minecraft:polished_deepslate
fill ~-6 ~0 ~1 ~6 ~0 ~3 minecraft:waxed_weathered_copper_grate
fill ~-5 ~1 ~1 ~5 ~1 ~1 minecraft:iron_bars
fill ~-5 ~1 ~3 ~5 ~1 ~3 minecraft:iron_bars
setblock ~-7 ~0 ~2 minecraft:yellow_terracotta
setblock ~7 ~0 ~2 minecraft:yellow_terracotta
