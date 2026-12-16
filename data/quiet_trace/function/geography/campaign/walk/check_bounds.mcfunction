# Check every route point, including the saved path immediately before placement.
execute store result score #cw_qx qt run data get storage quiet_trace:campaign walk.point.x
execute store result score #cw_qz qt run data get storage quiet_trace:campaign walk.point.z
scoreboard players operation #cp_minx qt = #cw_qx qt
scoreboard players operation #cp_maxx qt = #cw_qx qt
scoreboard players operation #cp_minz qt = #cw_qz qt
scoreboard players operation #cp_maxz qt = #cw_qz qt
data modify storage quiet_trace:campaign checks set from storage quiet_trace:campaign plan.reserves
data modify storage quiet_trace:campaign checks append from storage quiet_trace:campaign plan.sites[].bounds
scoreboard players set #cp_hit qt 0
execute if data storage quiet_trace:campaign checks[64] run scoreboard players set #cp_hit qt 1
execute if data storage quiet_trace:campaign checks[0] run function quiet_trace:geography/campaign/check_box
