execute if score #placed_13 qt matches 1.. run scoreboard players set #terrain_search qt 0
execute if score #conflict_13 qt matches 1 run scoreboard players set #terrain_search qt 0
execute if score #terrain_index qt matches 17.. run scoreboard players set #terrain_search qt 0
execute if score #terrain_search qt matches 0 run function quiet_trace:install/check_step
