execute if score #placed_14 qt matches 1.. run scoreboard players set #terrain_search qt 0
execute if score #conflict_14 qt matches 1 run scoreboard players set #terrain_search qt 0
execute if score #terrain_index qt matches 23.. run scoreboard players set #terrain_search qt 0
execute if score #terrain_search qt matches 0 run function quiet_trace:install/check_step
