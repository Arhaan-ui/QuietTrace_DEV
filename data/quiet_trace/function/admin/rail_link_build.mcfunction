execute unless score #cp_state qt matches 4 run return 0
execute if score #cw_state qt matches 1..6 run return 0
execute unless score #cr_state qt matches 0 run return 0
execute unless data storage quiet_trace:campaign rail_link{status:"surveyed"} run return 0
function quiet_trace:geography/campaign/rail/check_build
execute unless score #cr_ok qt matches 1 run return 0
execute store result score #cr_x qt run data get storage quiet_trace:campaign rail_link.a.x
execute store result score #cr_z qt run data get storage quiet_trace:campaign rail_link.a.z
data modify storage quiet_trace:campaign rail_link.status set value "building"
scoreboard players set #cr_state qt 4
