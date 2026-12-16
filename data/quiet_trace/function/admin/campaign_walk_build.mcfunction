execute if score #cr_state qt matches 1..6 run return 0
execute unless score #cw_state qt matches 3 run return 0
execute unless score #cp_state qt matches 4 run return 0
execute unless data storage quiet_trace:campaign walk{status:"surveyed"} run return 0
execute store result score #cw_from qt run data get storage quiet_trace:campaign walk.from
execute store result score #cw_to qt run data get storage quiet_trace:campaign walk.to
scoreboard players set #cw_endpoint_ok qt 0
function quiet_trace:geography/campaign/walk/recheck_endpoints with storage quiet_trace:campaign walk
execute unless score #cw_endpoint_ok qt matches 1 run return 0
scoreboard players set #cw_index qt 0
data modify storage quiet_trace:campaign walk.status set value "building"
scoreboard players set #cw_state qt 4
