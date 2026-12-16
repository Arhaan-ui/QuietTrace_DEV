function quiet_trace:geography/campaign/walk/release with storage quiet_trace:campaign walk.point
execute if score #cw_bad qt matches 1 run return run function quiet_trace:geography/campaign/walk/fail
execute if score #cw_bridge qt matches 1 run scoreboard players add #cw_span qt 1
execute if score #cw_bridge qt matches 0 run scoreboard players set #cw_span qt 0
execute if score #cw_span qt matches 13.. run return run function quiet_trace:geography/campaign/walk/fail
execute if score #cw_bridge qt matches 1 unless data storage quiet_trace:campaign walk.path[0] run return run function quiet_trace:geography/campaign/walk/fail
execute if score #cw_bridge qt matches 1 if score #cw_x qt = #cw_bx qt if score #cw_z qt = #cw_endz qt run return run function quiet_trace:geography/campaign/walk/fail
data modify storage quiet_trace:campaign walk.point.y set value 0
execute store result storage quiet_trace:campaign walk.point.bridge int 1 run scoreboard players get #cw_bridge qt
execute store result storage quiet_trace:campaign walk.point.y int 1 run scoreboard players get #cw_y qt
data modify storage quiet_trace:campaign walk.path append from storage quiet_trace:campaign walk.point
scoreboard players operation #cw_prev qt = #cw_y qt
function quiet_trace:geography/campaign/walk/advance
execute if score #cw_state qt matches 2 run scoreboard players set #cw_state qt 1
