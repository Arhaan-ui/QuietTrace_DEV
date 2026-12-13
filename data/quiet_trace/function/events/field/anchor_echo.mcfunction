playsound minecraft:block.respawn_anchor.ambient block @a[gamemode=survival,distance=..32] ~4 ~-1 ~-2 0.11 0.38
execute positioned ~4 ~-1 ~-2 run function quiet_trace:events/field/source_spawn
