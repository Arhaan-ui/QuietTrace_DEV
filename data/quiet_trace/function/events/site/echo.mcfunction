playsound minecraft:block.iron_trapdoor.close block @a[gamemode=survival,distance=..30] ~-2 ~-7 ~3 0.20 0.52
execute positioned ~-2 ~-7 ~3 run function quiet_trace:events/field/source_spawn
