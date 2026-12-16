execute if score #cn_edge qt matches 31.. run return run function quiet_trace:geography/campaign/network/complete
function quiet_trace:geography/campaign/generated/network_edge
execute unless score #cn_valid qt matches 1 run return run function quiet_trace:geography/campaign/network/blocked
execute if score #cn_mode qt matches 1 run return run function quiet_trace:geography/campaign/network/rail/start
scoreboard players set #cw_allow_bridge qt 1
function quiet_trace:geography/campaign/walk/select_link
execute unless data storage quiet_trace:campaign walk{status:"surveying"} run return run function quiet_trace:geography/campaign/network/blocked
execute store result storage quiet_trace:campaign network.edge int 1 run scoreboard players get #cn_edge qt
