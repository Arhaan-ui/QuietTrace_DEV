function quiet_trace:audio/dispatch {cue:"minecraft:block.iron_trapdoor.close voice @a[gamemode=survival,distance=..30] ~-2 ~-7 ~3 0.20 0.52",key:"13",targets:"@a[gamemode=survival,distance=..30]"}
execute positioned ~-2 ~-7 ~3 run function quiet_trace:events/field/source_spawn
