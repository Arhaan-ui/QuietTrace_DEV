function quiet_trace:encounter/flood/drain
scoreboard players set #fg_run qt 0
scoreboard players set #fg_age qt 0
scoreboard players set #flood_nw qt 0
fill ~-12 ~7 ~-16 ~-12 ~7 ~-16 minecraft:black_concrete replace minecraft:sea_lantern
scoreboard players set #flood_se qt 0
fill ~12 ~7 ~16 ~12 ~7 ~16 minecraft:black_concrete replace minecraft:sea_lantern
scoreboard players set #flood_ne qt 0
fill ~12 ~7 ~-16 ~12 ~7 ~-16 minecraft:black_concrete replace minecraft:sea_lantern
scoreboard players set #flood_sw qt 0
fill ~-12 ~7 ~16 ~-12 ~7 ~16 minecraft:black_concrete replace minecraft:sea_lantern
tellraw @a[gamemode=survival,distance=..36] {text:"Spillway drained. Press either white valve to restart.",color:"gray"}
