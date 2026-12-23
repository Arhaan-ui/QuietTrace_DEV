# Load and validate the saved route record for the current canonical graph edge.
# Walk geometry is replayed exactly; rails are re-surveyed between saved ports.
function quiet_trace:geography/campaign/generated/network_edge
execute unless score #cn_valid qt matches 1 run return run function quiet_trace:geography/campaign/network/blocked
scoreboard players operation #cn_expected_from qt = #cw_from qt
scoreboard players operation #cn_expected_to qt = #cw_to qt
execute store result storage quiet_trace:campaign network.load.index int 1 run scoreboard players get #cn_edge qt
data remove storage quiet_trace:campaign network.edgePlan
function quiet_trace:geography/campaign/network/load_planned with storage quiet_trace:campaign network.load
execute unless data storage quiet_trace:campaign network.edgePlan run return run function quiet_trace:geography/campaign/network/blocked
execute store result score #cn_planned_from qt run data get storage quiet_trace:campaign network.edgePlan.from
execute store result score #cn_planned_to qt run data get storage quiet_trace:campaign network.edgePlan.to
execute unless score #cn_planned_from qt = #cn_expected_from qt run return run function quiet_trace:geography/campaign/network/blocked
execute unless score #cn_planned_to qt = #cn_expected_to qt run return run function quiet_trace:geography/campaign/network/blocked
execute if score #cn_mode qt matches 1 unless data storage quiet_trace:campaign network.edgePlan{type:"rail"} run return run function quiet_trace:geography/campaign/network/blocked
execute unless score #cn_mode qt matches 1 unless data storage quiet_trace:campaign network.edgePlan{type:"trail"} run return run function quiet_trace:geography/campaign/network/blocked
execute store result score #cw_from qt run data get storage quiet_trace:campaign network.edgePlan.from
execute store result score #cw_to qt run data get storage quiet_trace:campaign network.edgePlan.to
execute if data storage quiet_trace:campaign network.edgePlan{type:"rail"} run return run function quiet_trace:geography/campaign/network/replay_rail
execute unless data storage quiet_trace:campaign network.edgePlan{type:"trail"} run return run function quiet_trace:geography/campaign/network/blocked
data modify storage quiet_trace:campaign walk set from storage quiet_trace:campaign network.edgePlan.walk
scoreboard players set #cw_state qt 3
