playsound minecraft:block.sculk_sensor.clicking block @a[gamemode=survival,distance=..32] ~-3 ~1 ~5 0.14 0.58
execute positioned ~-3 ~1 ~5 run function quiet_trace:events/field/source_spawn
