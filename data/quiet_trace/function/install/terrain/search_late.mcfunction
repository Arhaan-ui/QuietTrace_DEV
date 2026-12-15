# Survey a bounded series of eastward candidates from the previous station.
scoreboard players operation #candidate_distance qt = #terrain_index qt
scoreboard players set #late_spacing qt 128
scoreboard players operation #candidate_distance qt *= #late_spacing qt
scoreboard players add #candidate_distance qt 800
execute store result storage quiet_trace:late x int 1 run scoreboard players get #candidate_distance qt
execute unless score #terrain_phase qt matches 2 run return run function quiet_trace:install/terrain/late_load
execute if score #terrain_wait qt matches 1.. run return 0
execute if score #terrain_ticket_failed qt matches 0 run function quiet_trace:install/terrain/late_evaluate with storage quiet_trace:late
execute if score #foundation_pending qt matches 1 run return 0
function quiet_trace:install/terrain/late_release with storage quiet_trace:late
scoreboard players set #terrain_phase qt 0
scoreboard players add #terrain_index qt 1
execute if score #terrain_search qt matches 23 if score #placed_23 qt matches 1.. run scoreboard players set #terrain_search qt 0
execute if score #terrain_search qt matches 24 if score #placed_24 qt matches 1.. run scoreboard players set #terrain_search qt 0
execute if score #terrain_search qt matches 25 if score #placed_25 qt matches 1.. run scoreboard players set #terrain_search qt 0
execute if score #terrain_search qt matches 26 if score #placed_26 qt matches 1.. run scoreboard players set #terrain_search qt 0
execute if score #terrain_search qt matches 27 if score #placed_27 qt matches 1.. run scoreboard players set #terrain_search qt 0
execute if score #terrain_search qt matches 28 if score #placed_28 qt matches 1.. run scoreboard players set #terrain_search qt 0
execute if score #terrain_search qt matches 29 if score #placed_29 qt matches 1.. run scoreboard players set #terrain_search qt 0
execute if score #terrain_search qt matches 30 if score #placed_30 qt matches 1.. run scoreboard players set #terrain_search qt 0
execute if score #terrain_search qt matches 31 if score #placed_31 qt matches 1.. run scoreboard players set #terrain_search qt 0
execute if score #terrain_index qt matches 9.. run scoreboard players set #terrain_search qt 0
execute if score #terrain_search qt matches 0 run function quiet_trace:install/check_step
