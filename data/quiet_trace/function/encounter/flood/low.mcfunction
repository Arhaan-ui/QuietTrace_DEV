execute unless function quiet_trace:encounter/flood/intact run return run function quiet_trace:encounter/flood/fault
execute store result score #fg_cells qt run fill ~-15 ~-1 ~-6 ~15 ~-1 ~-10 minecraft:water replace minecraft:air
execute unless score #fg_cells qt matches 155 run return run function quiet_trace:encounter/flood/fault
execute store result score #fg_cells qt run fill ~-15 ~-1 ~6 ~15 ~-1 ~10 minecraft:water replace minecraft:air
execute unless score #fg_cells qt matches 155 run return run function quiet_trace:encounter/flood/fault
scoreboard players set #fg_run qt 2
scoreboard players set #fg_age qt 0
tellraw @a[gamemode=survival,distance=..36] {text:"Low water. Check both WHITE lamps.",color:"aqua"}
execute positioned ~0 ~0 ~-8 run function quiet_trace:audio/dispatch {cue:"minecraft:block.water.ambient voice @a[gamemode=survival,distance=..24] ~ ~ ~ 0.78 0.65",key:"29",targets:"@a[gamemode=survival,distance=..24]"}
