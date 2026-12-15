execute if score #terrain_wait qt matches 1.. run return 0
scoreboard players set #candidate_z_idx qt 1
execute if score #terrain_ticket_failed qt matches 0 positioned ~11200 ~ ~4128 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/20
execute if score #foundation_pending qt matches 1 run return 0
execute positioned ~11200 ~ ~4128 run function quiet_trace:install/terrain/tickets_64_remove
execute if score #placed_20 qt matches 1.. positioned ~11200 ~ ~4128 run forceload add ~ ~
scoreboard players set #terrain_phase qt 0
scoreboard players set #terrain_index qt 1
execute if score #placed_20 qt matches 1.. run scoreboard players set #terrain_search qt 0
execute if score #terrain_index qt matches 5.. run scoreboard players set #terrain_search qt 0
execute if score #terrain_search qt matches 0 run function quiet_trace:install/check_step
