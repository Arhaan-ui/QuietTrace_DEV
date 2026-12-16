execute store result storage quiet_trace:campaign walk.index int 1 run scoreboard players get #cw_index qt
function quiet_trace:geography/campaign/walk/get_point with storage quiet_trace:campaign walk
execute unless data storage quiet_trace:campaign walk.point.x run return run function quiet_trace:geography/campaign/walk/build_done
function quiet_trace:geography/campaign/walk/ticket with storage quiet_trace:campaign walk.point
execute if score #cw_state qt matches 4 run scoreboard players set #cw_state qt 5
