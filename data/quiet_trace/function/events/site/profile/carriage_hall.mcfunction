# Place the sound at the instrument or room that could have made it.
scoreboard players set @s qt_cd 112
execute positioned ~13 ~1 ~0 run function quiet_trace:audio/dispatch {cue:"minecraft:entity.minecart.riding voice @a[gamemode=survival,distance=..23] ~ ~ ~ 0.24 0.67",key:"32",targets:"@a[gamemode=survival,distance=..23]"}
