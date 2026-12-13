playsound minecraft:block.deepslate.break block @a[gamemode=survival,distance=..30] ~2 ~-4 ~5 0.30 0.64
execute positioned ~2 ~-4 ~5 run function quiet_trace:events/field/source_spawn
