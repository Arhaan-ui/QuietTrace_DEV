execute if score #cw_state qt matches 4..6 run return run function quiet_trace:geography/campaign/walk/build_paused
execute if score #cw_owned qt matches 1 run function quiet_trace:geography/campaign/walk/release with storage quiet_trace:campaign walk.point
data modify storage quiet_trace:campaign walk.status set value "rejected"
scoreboard players set #cw_state qt 0
