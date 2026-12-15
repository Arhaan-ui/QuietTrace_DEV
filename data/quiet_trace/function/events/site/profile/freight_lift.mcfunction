# Place the sound at the instrument or room that could have made it.
scoreboard players set @s qt_cd 86
execute if score #lift_phase qt matches 1..3 run return 0
execute positioned ~24 ~9 ~-12 run function quiet_trace:audio/dispatch {cue:"minecraft:block.chain.hit voice @a[gamemode=survival,distance=..26] ~ ~ ~ 0.44 0.62",key:"5",targets:"@a[gamemode=survival,distance=..26]"}
