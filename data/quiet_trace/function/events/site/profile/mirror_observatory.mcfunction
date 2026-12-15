# Place the sound at the instrument or room that could have made it.
scoreboard players set @s qt_cd 95
execute positioned ~0 ~6 ~9 run function quiet_trace:audio/dispatch {cue:"minecraft:block.amethyst_block.resonate voice @a[gamemode=survival,distance=..20] ~ ~ ~ 0.31 0.64",key:"2",targets:"@a[gamemode=survival,distance=..20]"}
