function quiet_trace:encounter/flood/drain
scoreboard players set #fg_run qt 5
tellraw @a[gamemode=survival,distance=..36] {text:"Both beds dry. Press the gold recorder key on the south walk.",color:"aqua"}
execute positioned ~0 ~-1 ~8 run function quiet_trace:audio/dispatch {cue:"minecraft:block.piston.contract voice @a[gamemode=survival,distance=..24] ~ ~ ~ 0.52 0.6",key:"23",targets:"@a[gamemode=survival,distance=..24]"}
