playsound minecraft:block.chain.hit block @a[gamemode=survival,distance=..32] ~2 ~1 ~-4 0.18 0.46
execute positioned ~2 ~1 ~-4 run function quiet_trace:events/field/source_spawn
