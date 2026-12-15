scoreboard players add #nc_depth qt 1
execute if score #nc_depth qt matches 48.. run return run scoreboard players set #nc_bad qt 1
execute positioned ~ ~-1 ~ run function quiet_trace:geography/north_cut/ground
