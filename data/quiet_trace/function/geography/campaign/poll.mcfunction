scoreboard players add #cp_age qt 1
scoreboard players set #cp_measured qt 0
$execute positioned $(x) 0 $(z) if loaded ~ ~ ~ positioned over motion_blocking_no_leaves summon minecraft:marker run function quiet_trace:geography/campaign/measure
execute if score #cp_measured qt matches 1 run return run function quiet_trace:geography/campaign/finish_probe
execute if score #cp_age qt matches 1200.. run function quiet_trace:geography/campaign/timeout
