scoreboard players set #cp_state qt 15
scoreboard players set #cp_part_done qt -1
function quiet_trace:geography/campaign/build/run_cavern with storage quiet_trace:campaign build.site
execute unless score #cp_part_done qt matches 0..1 run return run function quiet_trace:geography/campaign/build/interrupted
scoreboard players add #cp_batch qt 1
scoreboard players set #cp_state qt 10
execute if score #cp_part_done qt matches 1 run scoreboard players set #cp_batch qt 0
execute if score #cp_part_done qt matches 1 run scoreboard players set #cp_state qt 11
