scoreboard players set #fg_sw qt 1
execute if score #flood_sw qt matches 1 run return 0
execute unless score #fg_run qt matches 4 run return run tellraw @a[gamemode=survival,distance=..36] {text:"Blue valves need high water. Close both white valves and wait for the rise.",color:"yellow"}
scoreboard players set #flood_sw qt 1
tellraw @a[gamemode=survival,distance=..36] {text:"SW valve closed.",color:"aqua"}
execute positioned ~-12 ~6 ~15 run function quiet_trace:audio/dispatch {cue:"minecraft:block.iron_trapdoor.close voice @a[gamemode=survival,distance=..24] ~ ~ ~ 0.55 0.95",key:"13",targets:"@a[gamemode=survival,distance=..24]"}
fill ~-12 ~7 ~16 ~-12 ~7 ~16 minecraft:sea_lantern replace minecraft:black_concrete
