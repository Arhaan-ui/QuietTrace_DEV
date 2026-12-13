playsound minecraft:block.gravel.step block @a[gamemode=survival,distance=..30] ~-3 ~ ~-4 0.34 0.72
execute positioned ~-3 ~ ~-4 run function quiet_trace:events/field/source_spawn
