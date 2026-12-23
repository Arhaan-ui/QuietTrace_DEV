# Calculate the route stub from the actual surveyed site origin and selected port.
execute store result score #cn_prepare_site_x qt run data get storage quiet_trace:campaign network.connectorPrep.siteX
execute store result score #cn_prepare_site_z qt run data get storage quiet_trace:campaign network.connectorPrep.siteZ
execute store result score #cn_prepare_port_x qt run data get storage quiet_trace:campaign network.connectorPrep.port.x
execute store result score #cn_prepare_port_z qt run data get storage quiet_trace:campaign network.connectorPrep.port.z
scoreboard players operation #cn_prepare_dx qt = #cn_prepare_port_x qt
scoreboard players operation #cn_prepare_dx qt -= #cn_prepare_site_x qt
scoreboard players operation #cn_prepare_dz qt = #cn_prepare_port_z qt
scoreboard players operation #cn_prepare_dz qt -= #cn_prepare_site_z qt
scoreboard players operation #cn_prepare_absx qt = #cn_prepare_dx qt
scoreboard players operation #cn_prepare_absz qt = #cn_prepare_dz qt
scoreboard players set #cn_prepare_neg qt -1
execute if score #cn_prepare_absx qt matches ..-1 run scoreboard players operation #cn_prepare_absx qt *= #cn_prepare_neg qt
execute if score #cn_prepare_absz qt matches ..-1 run scoreboard players operation #cn_prepare_absz qt *= #cn_prepare_neg qt
scoreboard players set #cn_prepare_facex qt 0
scoreboard players set #cn_prepare_facez qt 0
execute if score #cn_prepare_absx qt >= #cn_prepare_absz qt if score #cn_prepare_dx qt matches 1.. run scoreboard players set #cn_prepare_facex qt 1
execute if score #cn_prepare_absx qt >= #cn_prepare_absz qt if score #cn_prepare_dx qt matches ..-1 run scoreboard players set #cn_prepare_facex qt -1
execute if score #cn_prepare_absx qt < #cn_prepare_absz qt if score #cn_prepare_dz qt matches 1.. run scoreboard players set #cn_prepare_facez qt 1
execute if score #cn_prepare_absx qt < #cn_prepare_absz qt if score #cn_prepare_dz qt matches ..-1 run scoreboard players set #cn_prepare_facez qt -1
# Some authored entrances face sideways relative to the site center. Preserve
# their builder-defined outward face instead of inferring a radial direction.
execute if data storage quiet_trace:campaign network.connectorPrep.port{face:"north"} run scoreboard players set #cn_prepare_facex qt 0
execute if data storage quiet_trace:campaign network.connectorPrep.port{face:"north"} run scoreboard players set #cn_prepare_facez qt -1
execute if data storage quiet_trace:campaign network.connectorPrep.port{face:"south"} run scoreboard players set #cn_prepare_facex qt 0
execute if data storage quiet_trace:campaign network.connectorPrep.port{face:"south"} run scoreboard players set #cn_prepare_facez qt 1
execute if data storage quiet_trace:campaign network.connectorPrep.port{face:"west"} run scoreboard players set #cn_prepare_facex qt -1
execute if data storage quiet_trace:campaign network.connectorPrep.port{face:"west"} run scoreboard players set #cn_prepare_facez qt 0
execute if data storage quiet_trace:campaign network.connectorPrep.port{face:"east"} run scoreboard players set #cn_prepare_facex qt 1
execute if data storage quiet_trace:campaign network.connectorPrep.port{face:"east"} run scoreboard players set #cn_prepare_facez qt 0
scoreboard players set #cn_prepare_step qt 2
scoreboard players operation #cn_prepare_appx qt = #cn_prepare_facex qt
scoreboard players operation #cn_prepare_appx qt *= #cn_prepare_step qt
scoreboard players operation #cn_prepare_appx qt += #cn_prepare_port_x qt
scoreboard players operation #cn_prepare_appz qt = #cn_prepare_facez qt
scoreboard players operation #cn_prepare_appz qt *= #cn_prepare_step qt
scoreboard players operation #cn_prepare_appz qt += #cn_prepare_port_z qt
data modify storage quiet_trace:campaign network.connectorPrep.approach set value {}
execute store result storage quiet_trace:campaign network.connectorPrep.approach.x int 1 run scoreboard players get #cn_prepare_appx qt
execute store result storage quiet_trace:campaign network.connectorPrep.approach.z int 1 run scoreboard players get #cn_prepare_appz qt
# Route probes store the player's feet Y; a port is the floor block, so the
# one-cell outward connector is one block above the surveyed port floor.
execute store result score #cn_prepare_y qt run data get storage quiet_trace:campaign network.connectorPrep.port.y
scoreboard players add #cn_prepare_y qt 1
execute store result storage quiet_trace:campaign network.connectorPrep.approach.y int 1 run scoreboard players get #cn_prepare_y qt
function quiet_trace:geography/campaign/network/conflict/write_site_connector with storage quiet_trace:campaign network.connectorPrep
