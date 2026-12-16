scoreboard players set #cp_ready qt 0
scoreboard players set #cp_datum_bad qt 0
execute if data storage quiet_trace:campaign build.site{mode:"underground"} run function quiet_trace:geography/campaign/build/check_datum
execute if score #cp_datum_bad qt matches 1 run return run function quiet_trace:geography/campaign/build/fail
$execute in minecraft:overworld positioned $(x) 0 $(z) if data storage quiet_trace:campaign build.site{mode:"surface"} positioned over motion_blocking_no_leaves summon minecraft:marker run function quiet_trace:geography/campaign/build/check_height
$execute in minecraft:overworld positioned $(x) 0 $(z) if data storage quiet_trace:campaign build.site{mode:"underground"} unless data storage quiet_trace:campaign build.site{stage:27} positioned ~ ~ ~-39 positioned over motion_blocking_no_leaves summon minecraft:marker run function quiet_trace:geography/campaign/build/check_height
$execute in minecraft:overworld positioned $(x) 0 $(z) if data storage quiet_trace:campaign build.site{stage:27} positioned ~11 ~ ~-18 positioned over motion_blocking_no_leaves summon minecraft:marker run function quiet_trace:geography/campaign/build/check_height
$execute in minecraft:overworld positioned $(x) $(y) $(z) run function quiet_trace:geography/campaign/build/check_empty
execute unless score #cp_ready qt matches 1 run return run function quiet_trace:geography/campaign/build/fail
scoreboard players set #cp_state qt 9
