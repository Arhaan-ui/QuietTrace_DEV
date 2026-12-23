scoreboard players add #cn_edge qt 1
scoreboard players set #cw_variant qt 0
data modify storage quiet_trace:campaign network.attempts set value []
data remove storage quiet_trace:campaign network.detourSite
data remove storage quiet_trace:campaign network.detour_input
data remove storage quiet_trace:campaign network.terrainObstacle
execute store result storage quiet_trace:campaign network.edge int 1 run scoreboard players get #cn_edge qt
execute if score #cp_install qt matches 1 if score #cn_edge qt matches 32.. run return run function quiet_trace:geography/campaign/network/complete
execute unless score #cp_install qt matches 1 if score #cn_edge qt matches 31.. run return run function quiet_trace:geography/campaign/network/complete
function quiet_trace:geography/campaign/network/dispatch
