execute if score #cr_state qt matches 4..6 run return 0
execute unless data storage quiet_trace:campaign rail_link{status:"rejected"} unless data storage quiet_trace:campaign rail_link{status:"surveyed"} unless data storage quiet_trace:campaign rail_link{status:"checking"} run return 0
execute if score #cr_owned qt matches 1 run function quiet_trace:geography/campaign/rail/release with storage quiet_trace:campaign rail_point
data remove storage quiet_trace:campaign rail_link
data remove storage quiet_trace:campaign rail_input
scoreboard players set #cr_state qt 0
