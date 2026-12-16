function quiet_trace:geography/campaign/walk/check_bounds
execute if score #cp_hit qt matches 1 run scoreboard players set #cw_bad qt 1
execute if score #cp_hit qt matches 1 run scoreboard players set #cw_measured qt 1
execute if score #cp_hit qt matches 1 run return 0
$execute positioned $(x) $(y) $(z) if loaded ~ ~ ~ run function quiet_trace:geography/campaign/walk/check_at
