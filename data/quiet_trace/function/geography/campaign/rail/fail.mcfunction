execute if score #cr_owned qt matches 1 run function quiet_trace:geography/campaign/rail/release with storage quiet_trace:campaign rail_point
execute if score #cr_dispatch qt matches 4..5 run return run function quiet_trace:geography/campaign/rail/pause
data modify storage quiet_trace:campaign rail_link.status set value "rejected"
scoreboard players set #cr_state qt 0
