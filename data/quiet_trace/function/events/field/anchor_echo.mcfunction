function quiet_trace:audio/dispatch {cue:"minecraft:block.respawn_anchor.ambient voice @a[gamemode=survival,distance=..32] ~4 ~-1 ~-2 0.11 0.38",key:"25",targets:"@a[gamemode=survival,distance=..32]"}
execute positioned ~4 ~-1 ~-2 run function quiet_trace:events/field/source_spawn
