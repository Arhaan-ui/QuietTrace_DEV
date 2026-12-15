# Place the sound at the instrument or room that could have made it.
scoreboard players set @s qt_cd 66
execute positioned ~1 ~-4 ~3 run function quiet_trace:audio/dispatch {cue:"minecraft:block.water.ambient voice @a[gamemode=survival,distance=..17] ~ ~ ~ 0.52 0.58",key:"29",targets:"@a[gamemode=survival,distance=..17]"}
