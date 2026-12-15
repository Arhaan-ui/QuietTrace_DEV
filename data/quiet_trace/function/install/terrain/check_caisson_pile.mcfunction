# Select the shortest supported pile at this column.
scoreboard players set #qt_pile_bad qt 0
scoreboard players set #qt_pile_depth qt 64
function quiet_trace:install/terrain/check_caisson_bearing
execute if score #qt_pile_bad qt matches 1 run function quiet_trace:install/terrain/check_caisson_pile_medium
execute if score #qt_pile_bad qt matches 1 if score #candidate_rail_y qt matches 0.. run function quiet_trace:install/terrain/check_caisson_pile_deep
execute if score #qt_pile_bad qt matches 1 run scoreboard players set #qt_bearing_bad qt 1
