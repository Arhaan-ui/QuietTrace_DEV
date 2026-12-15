# Place the sound at the instrument or room that could have made it.
scoreboard players set @s qt_cd 95
execute positioned ~0 ~2 ~6 run function quiet_trace:audio/dispatch {cue:"minecraft:block.gravel.step voice @a[gamemode=survival,distance=..21] ~ ~ ~ 0.32 0.71",key:"11",targets:"@a[gamemode=survival,distance=..21]"}
