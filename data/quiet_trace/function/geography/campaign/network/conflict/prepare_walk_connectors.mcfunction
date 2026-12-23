# Save exact surveyed site ports and the two-cell route-stub attachment point.
# The generator marks port + 1..4 route samples; the planner leaves the port by
# two cells, so this uses the authored step-2 sample rather than a path-index guess.
data modify storage quiet_trace:campaign walk.connectors set value [{id:0,type:"trail",port:{},approach:{}},{id:0,type:"trail",port:{},approach:{}}]
data modify storage quiet_trace:campaign walk.connectors[0].id set from storage quiet_trace:campaign walk.from
data modify storage quiet_trace:campaign walk.connectors[0].port set from storage quiet_trace:campaign walk.a
data modify storage quiet_trace:campaign walk.connectors[1].id set from storage quiet_trace:campaign walk.to
data modify storage quiet_trace:campaign walk.connectors[1].port set from storage quiet_trace:campaign walk.b
execute store result score #cn_prepare_site qt run data get storage quiet_trace:campaign walk.from
execute if score #cn_prepare_site qt matches 4..31 run scoreboard players operation #cn_prepare_index qt = #cn_prepare_site qt
execute if score #cn_prepare_site qt matches 4..31 run scoreboard players remove #cn_prepare_index qt 4
execute if score #cn_prepare_site qt matches 4..31 store result storage quiet_trace:campaign network.connectorPrep.id int 1 run scoreboard players get #cn_prepare_site qt
execute if score #cn_prepare_site qt matches 4..31 store result storage quiet_trace:campaign network.connectorPrep.index int 1 run scoreboard players get #cn_prepare_index qt
execute if score #cn_prepare_site qt matches 4..31 run data modify storage quiet_trace:campaign network.connectorPrep.port set from storage quiet_trace:campaign walk.a
execute if score #cn_prepare_site qt matches 4..31 run data modify storage quiet_trace:campaign network.connectorPrep.slot set value 0
execute if score #cn_prepare_site qt matches 4..31 run function quiet_trace:geography/campaign/network/conflict/prepare_site_connector with storage quiet_trace:campaign network.connectorPrep
execute if score #cn_prepare_site qt matches 4..31 run function quiet_trace:geography/campaign/network/conflict/prepare_site_connector_finish
execute store result score #cn_prepare_site qt run data get storage quiet_trace:campaign walk.to
execute if score #cn_prepare_site qt matches 4..31 run scoreboard players operation #cn_prepare_index qt = #cn_prepare_site qt
execute if score #cn_prepare_site qt matches 4..31 run scoreboard players remove #cn_prepare_index qt 4
execute if score #cn_prepare_site qt matches 4..31 store result storage quiet_trace:campaign network.connectorPrep.id int 1 run scoreboard players get #cn_prepare_site qt
execute if score #cn_prepare_site qt matches 4..31 store result storage quiet_trace:campaign network.connectorPrep.index int 1 run scoreboard players get #cn_prepare_index qt
execute if score #cn_prepare_site qt matches 4..31 run data modify storage quiet_trace:campaign network.connectorPrep.port set from storage quiet_trace:campaign walk.b
execute if score #cn_prepare_site qt matches 4..31 run data modify storage quiet_trace:campaign network.connectorPrep.slot set value 1
execute if score #cn_prepare_site qt matches 4..31 run function quiet_trace:geography/campaign/network/conflict/prepare_site_connector with storage quiet_trace:campaign network.connectorPrep
execute if score #cn_prepare_site qt matches 4..31 run function quiet_trace:geography/campaign/network/conflict/prepare_site_connector_finish
data remove storage quiet_trace:campaign network.connectorPrep
