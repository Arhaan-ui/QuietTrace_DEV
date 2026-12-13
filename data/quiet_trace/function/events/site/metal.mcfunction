playsound minecraft:block.chain.hit block @a[gamemode=survival,distance=..30] ~3 ~2 ~-3 0.24 0.56
execute positioned ~3 ~2 ~-3 run function quiet_trace:events/field/source_spawn
