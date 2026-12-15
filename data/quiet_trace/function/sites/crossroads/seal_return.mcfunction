# Close the outer corners before the delayed water sweep.
fill ~-23 ~1 ~19 ~-21 ~3 ~19 minecraft:deepslate_bricks
fill ~-8 ~1 ~19 ~-4 ~3 ~19 minecraft:deepslate_bricks
fill ~-4 ~1 ~18 ~-4 ~3 ~19 minecraft:deepslate_bricks
fill ~-8 ~4 ~18 ~-4 ~4 ~19 minecraft:deepslate_tiles
schedule function quiet_trace:sites/crossroads/clear_return_water 40t replace
