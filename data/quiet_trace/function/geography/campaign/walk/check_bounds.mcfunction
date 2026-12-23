# Check every route point, including the saved path immediately before placement.
execute store result score #cw_qx qt run data get storage quiet_trace:campaign walk.point.x
execute store result score #cw_qz qt run data get storage quiet_trace:campaign walk.point.z
scoreboard players operation #cp_minx qt = #cw_qx qt
scoreboard players operation #cp_maxx qt = #cw_qx qt
scoreboard players operation #cp_minz qt = #cw_qz qt
scoreboard players operation #cp_maxz qt = #cw_qz qt
data modify storage quiet_trace:campaign checks set from storage quiet_trace:campaign plan.reserves
# Distinguish a saved-site collision from a protected-area collision. The
# generated site scan overwrites this sentinel only when it actually runs.
scoreboard players set #cw_check_stage qt 32
# Only the default-install opening trail may leave the spawn reserve. Optional
# future-base reserves remain in the list and continue to block the route.
execute if score #cp_install qt matches 1 if score #cw_from qt matches 3 run data remove storage quiet_trace:campaign checks[0]
scoreboard players set #cp_hit qt 0
execute if data storage quiet_trace:campaign checks[0] run function quiet_trace:geography/campaign/check_box
execute if score #cp_hit qt matches 0 run function quiet_trace:geography/campaign/generated/walk/check_sites
