execute unless score #terrain_phase qt matches 2 run return run function quiet_trace:install/terrain/14_load_22
execute if score #terrain_wait qt matches 1.. run return 0
scoreboard players set #candidate_z_idx qt 3
scoreboard players set #terrain_blocked qt 0
execute if score #terrain_ticket_failed qt matches 0 positioned ~1472 ~ ~-896 positioned over motion_blocking_no_leaves run function quiet_trace:install/terrain/check_junction_grade

execute positioned ~1472 ~ ~-896 positioned over motion_blocking_no_leaves if entity @e[type=minecraft:marker,tag=qt_site,distance=..80,limit=1] run scoreboard players set #terrain_blocked qt 1
execute if score #terrain_ticket_failed qt matches 0 if score #terrain_blocked qt matches 0 positioned ~1472 ~ ~-896 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/14
execute positioned ~1472 ~ ~-896 run function quiet_trace:install/terrain/tickets_64_remove
execute if score #placed_14 qt matches 1.. positioned ~1472 ~ ~-896 run forceload add ~ ~
execute if score #junction_lookahead_owned qt matches 1 positioned ~2272 ~ ~-896 run forceload remove ~ ~
scoreboard players set #junction_lookahead_owned qt 0
scoreboard players set #terrain_phase qt 0
scoreboard players set #terrain_index qt 23
function quiet_trace:install/terrain/finish_14
