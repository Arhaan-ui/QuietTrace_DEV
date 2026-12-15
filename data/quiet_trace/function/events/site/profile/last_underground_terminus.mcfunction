# Place the sound at the instrument or room that could have made it.
scoreboard players set @s qt_cd 95
execute positioned ~0 ~7 ~0 run function quiet_trace:audio/dispatch {cue:"minecraft:block.bell.use voice @a[gamemode=survival,distance=..27] ~ ~ ~ 0.51 0.61",key:"4",targets:"@a[gamemode=survival,distance=..27]"}
