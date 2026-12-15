# Place the sound at the instrument or room that could have made it.
scoreboard players set @s qt_cd 110
execute if score #fg_run qt matches 1..4 run return 0
execute positioned ~0 ~-1 ~-8 run function quiet_trace:audio/dispatch {cue:"minecraft:block.water.ambient voice @a[gamemode=survival,distance=..24] ~ ~ ~ 0.36 0.48",key:"29",targets:"@a[gamemode=survival,distance=..24]"}
