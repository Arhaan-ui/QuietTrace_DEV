scoreboard players set #fg_nw qt 1
execute if score #flood_nw qt matches 1 run return 0
execute if score #fg_run qt matches 0 run function quiet_trace:encounter/flood/start
execute unless score #fg_run qt matches 1..2 run return 0
scoreboard players set #flood_nw qt 1
tellraw @a[gamemode=survival,distance=..36] {text:"NW valve closed.",color:"aqua"}
execute positioned ~-12 ~6 ~-15 run function quiet_trace:audio/dispatch {cue:"minecraft:block.iron_trapdoor.close voice @a[gamemode=survival,distance=..24] ~ ~ ~ 0.55 0.7",key:"13",targets:"@a[gamemode=survival,distance=..24]"}
fill ~-12 ~7 ~-16 ~-12 ~7 ~-16 minecraft:sea_lantern replace minecraft:black_concrete
