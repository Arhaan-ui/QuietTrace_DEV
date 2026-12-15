# Only swap the authored lens material. Do not clear surrounding blocks.
fill ~-4 ~9 ~-17 ~-4 ~9 ~-17 minecraft:shroomlight replace minecraft:verdant_froglight
fill ~4 ~9 ~-17 ~4 ~9 ~-17 minecraft:shroomlight replace minecraft:verdant_froglight
execute positioned ~0 ~7 ~-16 run function quiet_trace:audio/dispatch {cue:"minecraft:block.chain.hit voice @a[gamemode=survival,distance=..32] ~ ~ ~ 1.25 1.4",key:"5",targets:"@a[gamemode=survival,distance=..32]"}
