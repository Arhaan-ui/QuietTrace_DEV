# Place the sound at the instrument or room that could have made it.
scoreboard players set @s qt_cd 92
execute if entity @s[tag=qt_pressure_plant,scores={qt=1..}] run return 0
execute positioned ~7 ~3 ~-9 run function quiet_trace:audio/dispatch {cue:"minecraft:block.note_block.bass voice @a[gamemode=survival,distance=..24] ~ ~ ~ 0.46 0.5",key:"17",targets:"@a[gamemode=survival,distance=..24]"}
