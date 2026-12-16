scoreboard players add #cn_edge qt 1
scoreboard players set #cw_variant qt 0
data modify storage quiet_trace:campaign network.attempts set value []
execute store result storage quiet_trace:campaign network.edge int 1 run scoreboard players get #cn_edge qt
execute if score #cn_edge qt matches 31.. run return run function quiet_trace:geography/campaign/network/complete
function quiet_trace:geography/campaign/network/dispatch
