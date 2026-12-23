scoreboard players set #install_started qt 1
execute if data storage quiet_trace:campaign build.site{mode:"underground"} if score #cp_seal qt matches ..23 run return run function quiet_trace:geography/campaign/build/seal
scoreboard players set #cp_state qt 15
scoreboard players set #cp_part_done qt -1
function quiet_trace:geography/campaign/build/foundation/extend_surface with storage quiet_trace:campaign build.site
function quiet_trace:geography/campaign/build/run_prepare with storage quiet_trace:campaign build.site
execute unless score #cp_part_done qt matches 0..1 run return run function quiet_trace:geography/campaign/build/interrupted
scoreboard players add #cp_batch qt 1
scoreboard players set #cp_state qt 9
execute if score #cp_part_done qt matches 1 run scoreboard players set #cp_batch qt 0
execute if score #cp_part_done qt matches 1 run scoreboard players set #cp_state qt 10
