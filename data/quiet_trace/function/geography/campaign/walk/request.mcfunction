# The constructed centreline must avoid every reserved site envelope.
scoreboard players operation #cp_minx qt = #cw_x qt
scoreboard players operation #cp_maxx qt = #cw_x qt
scoreboard players operation #cp_minz qt = #cw_z qt
scoreboard players operation #cp_maxz qt = #cw_z qt
data modify storage quiet_trace:campaign checks set from storage quiet_trace:campaign plan.reserves
data modify storage quiet_trace:campaign checks append from storage quiet_trace:campaign plan.sites[].bounds
scoreboard players set #cp_hit qt 0
execute if data storage quiet_trace:campaign checks[64] run scoreboard players set #cp_hit qt 1
execute if data storage quiet_trace:campaign checks[0] run function quiet_trace:geography/campaign/check_box
execute if score #cp_hit qt matches 1 run return run function quiet_trace:geography/campaign/walk/fail
function quiet_trace:geography/campaign/walk/point
function quiet_trace:geography/campaign/walk/check_bounds
execute if score #cp_hit qt matches 1 run return run function quiet_trace:geography/campaign/walk/fail
function quiet_trace:geography/campaign/walk/ticket with storage quiet_trace:campaign walk.point
execute if score #cw_state qt matches 1 run scoreboard players set #cw_state qt 2
