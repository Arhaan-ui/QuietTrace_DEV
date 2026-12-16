execute if score #cr_state qt matches 4..6 run return run function quiet_trace:geography/campaign/rail/pause
execute if score #cr_state qt matches 2 if score #cr_owned qt matches 1 run function quiet_trace:geography/campaign/rail/release with storage quiet_trace:campaign rail_point
execute if score #cr_state qt matches 2 run scoreboard players set #cr_state qt 1
