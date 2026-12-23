# Site survey and network preflight share the same dominant-axis, two-cell stub.
# Derive it from the selected authored port using the same face rule as
# network/conflict/prepare_site_connector_finish.
execute unless data storage quiet_trace:campaign work.port.dx run scoreboard players set #cp_reason qt 7
execute unless data storage quiet_trace:campaign work.port.dz run scoreboard players set #cp_reason qt 7
execute if score #cp_reason qt matches 7 run return 0
data modify storage quiet_trace:campaign work.connectorProbe set value {}
execute store result score #cp_portx qt run data get storage quiet_trace:campaign work.port.dx
execute store result score #cp_portz qt run data get storage quiet_trace:campaign work.port.dz
scoreboard players operation #cp_absx qt = #cp_portx qt
scoreboard players operation #cp_absz qt = #cp_portz qt
scoreboard players set #cp_neg qt -1
execute if score #cp_absx qt matches ..-1 run scoreboard players operation #cp_absx qt *= #cp_neg qt
execute if score #cp_absz qt matches ..-1 run scoreboard players operation #cp_absz qt *= #cp_neg qt
scoreboard players set #cp_facex qt 0
scoreboard players set #cp_facez qt 0
execute if score #cp_absx qt >= #cp_absz qt if score #cp_portx qt matches 1.. run scoreboard players set #cp_facex qt 1
execute if score #cp_absx qt >= #cp_absz qt if score #cp_portx qt matches ..-1 run scoreboard players set #cp_facex qt -1
execute if score #cp_absx qt < #cp_absz qt if score #cp_portz qt matches 1.. run scoreboard players set #cp_facez qt 1
execute if score #cp_absx qt < #cp_absz qt if score #cp_portz qt matches ..-1 run scoreboard players set #cp_facez qt -1
scoreboard players set #cp_step qt 2
scoreboard players operation #cp_dx qt = #cp_facex qt
scoreboard players operation #cp_dx qt *= #cp_step qt
scoreboard players operation #cp_dx qt += #cp_portx qt
scoreboard players operation #cp_dz qt = #cp_facez qt
scoreboard players operation #cp_dz qt *= #cp_step qt
scoreboard players operation #cp_dz qt += #cp_portz qt
execute store result score #cp_px qt run data get storage quiet_trace:campaign work.result.x
execute store result score #cp_pz qt run data get storage quiet_trace:campaign work.result.z
scoreboard players operation #cp_px qt += #cp_dx qt
scoreboard players operation #cp_pz qt += #cp_dz qt
execute store result storage quiet_trace:campaign work.connectorProbe.x int 1 run scoreboard players get #cp_px qt
execute store result storage quiet_trace:campaign work.connectorProbe.z int 1 run scoreboard players get #cp_pz qt
execute if data storage quiet_trace:campaign work{mode:"surface"} run scoreboard players operation #cp_delta qt = #cp_y qt
execute if data storage quiet_trace:campaign work{mode:"underground"} unless data storage quiet_trace:campaign work.port.surfaceY run scoreboard players set #cp_reason qt 7
execute if data storage quiet_trace:campaign work{mode:"underground"} if data storage quiet_trace:campaign work.port.surfaceY store result score #cp_delta qt run data get storage quiet_trace:campaign work.port.surfaceY
scoreboard players add #cp_delta qt 1
execute store result storage quiet_trace:campaign work.connectorProbe.y int 1 run scoreboard players get #cp_delta qt
execute if score #cp_reason qt matches 0 run function quiet_trace:geography/campaign/check_candidate_connector_cell with storage quiet_trace:campaign work.connectorProbe
