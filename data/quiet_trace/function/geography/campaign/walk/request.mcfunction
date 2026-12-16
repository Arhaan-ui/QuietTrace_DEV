# The constructed centreline must avoid every reserved site envelope.
scoreboard players operation #cp_minx qt = #cw_x qt
scoreboard players operation #cp_maxx qt = #cw_x qt
scoreboard players operation #cp_minz qt = #cw_z qt
scoreboard players operation #cp_maxz qt = #cw_z qt
data modify storage quiet_trace:campaign checks set from storage quiet_trace:campaign plan.reserves
scoreboard players set #cp_hit qt 0
execute if data storage quiet_trace:campaign checks[0] run function quiet_trace:geography/campaign/check_box
execute if score #cp_hit qt matches 1 run return run function quiet_trace:geography/campaign/walk/fail
function quiet_trace:geography/campaign/walk/point
execute store result score #cw_qx qt run data get storage quiet_trace:campaign walk.point.x
execute store result score #cw_qz qt run data get storage quiet_trace:campaign walk.point.z
function quiet_trace:geography/campaign/generated/walk/check_sites
execute if score #cp_hit qt matches 1 run return run function quiet_trace:geography/campaign/walk/fail
function quiet_trace:geography/campaign/walk/check_bounds
execute if score #cp_hit qt matches 1 run return run function quiet_trace:geography/campaign/walk/fail
function quiet_trace:geography/campaign/walk/ticket with storage quiet_trace:campaign walk.point
execute if score #cw_state qt matches 1 run scoreboard players set #cw_state qt 2
