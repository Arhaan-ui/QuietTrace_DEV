# Place the sound at the instrument or room that could have made it.
scoreboard players set @s qt_cd 110
execute positioned ~0 ~-5 ~-11 run function quiet_trace:audio/dispatch {cue:"minecraft:block.chain.hit voice @a[gamemode=survival,distance=..24] ~ ~ ~ 0.27 0.48",key:"5",targets:"@a[gamemode=survival,distance=..24]"}
