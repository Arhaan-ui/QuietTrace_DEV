# Place the sound at the instrument or room that could have made it.
scoreboard players set @s qt_cd 85
execute positioned ~0 ~2 ~5 run function quiet_trace:audio/dispatch {cue:"minecraft:block.wooden_door.open voice @a[gamemode=survival,distance=..23] ~ ~ ~ 0.26 0.66",key:"31",targets:"@a[gamemode=survival,distance=..23]"}
