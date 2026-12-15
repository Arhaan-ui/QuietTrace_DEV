# Place the sound at the instrument or room that could have made it.
scoreboard players set @s qt_cd 82
execute positioned ~0 ~-14 ~9 run function quiet_trace:audio/dispatch {cue:"minecraft:block.amethyst_block.chime voice @a[gamemode=survival,distance=..17] ~ ~ ~ 0.26 0.62",key:"1",targets:"@a[gamemode=survival,distance=..17]"}
