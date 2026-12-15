# Place the sound at the instrument or room that could have made it.
scoreboard players set @s qt_cd 80
execute positioned ~0 ~-9 ~-7 run function quiet_trace:audio/dispatch {cue:"minecraft:block.wooden_door.close voice @a[gamemode=survival,distance=..23] ~ ~ ~ 0.28 0.67",key:"30",targets:"@a[gamemode=survival,distance=..23]"}
