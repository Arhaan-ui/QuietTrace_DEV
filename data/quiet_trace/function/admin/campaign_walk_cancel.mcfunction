# Only an unbuilt survey can be discarded.
execute unless score #cw_state qt matches 1..3 unless data storage quiet_trace:campaign walk{status:"rejected"} run return 0
execute if score #cw_owned qt matches 1 run function quiet_trace:geography/campaign/walk/release with storage quiet_trace:campaign walk.point
data remove storage quiet_trace:campaign walk
scoreboard players set #cw_state qt 0
