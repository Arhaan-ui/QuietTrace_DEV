data remove storage quiet_trace:campaign network.conflictProbe.point
execute store result storage quiet_trace:campaign network.conflictProbe.index int 1 run scoreboard players get #cn_probe_index qt
function quiet_trace:geography/campaign/network/conflict/load_walk_point with storage quiet_trace:campaign network.conflictProbe
execute unless data storage quiet_trace:campaign network.conflictProbe.point.x run scoreboard players set #cn_probe_phase qt 2
execute unless data storage quiet_trace:campaign network.conflictProbe.point.x run scoreboard players set #cn_probe_index qt 0
execute unless data storage quiet_trace:campaign network.conflictProbe.point.x run return 0
execute store result score #cn_probe_x qt run data get storage quiet_trace:campaign network.conflictProbe.point.x
execute store result score #cn_probe_y qt run data get storage quiet_trace:campaign network.conflictProbe.point.y
execute store result score #cn_probe_z qt run data get storage quiet_trace:campaign network.conflictProbe.point.z
scoreboard players operation #cn_probe_surface qt = #cn_probe_y qt
scoreboard players remove #cn_probe_surface qt 1
data modify storage quiet_trace:campaign network.conflictProbe set value {}
execute store result storage quiet_trace:campaign network.conflictProbe.index int 1 run scoreboard players get #cn_probe_index qt
execute store result storage quiet_trace:campaign network.conflictProbe.x int 1 run scoreboard players get #cn_probe_x qt
execute store result storage quiet_trace:campaign network.conflictProbe.z int 1 run scoreboard players get #cn_probe_z qt
execute store result storage quiet_trace:campaign network.conflictProbe.surfaceY int 1 run scoreboard players get #cn_probe_surface qt
execute store result storage quiet_trace:campaign network.conflictProbe.clearY0 int 1 run scoreboard players get #cn_probe_y qt
scoreboard players operation #cn_probe_surface qt = #cn_probe_y qt
scoreboard players add #cn_probe_surface qt 1
execute store result storage quiet_trace:campaign network.conflictProbe.clearY1 int 1 run scoreboard players get #cn_probe_surface qt
scoreboard players add #cn_probe_surface qt 1
execute store result storage quiet_trace:campaign network.conflictProbe.clearY2 int 1 run scoreboard players get #cn_probe_surface qt
execute store result storage quiet_trace:campaign network.conflictProbe.footY int 1 run scoreboard players get #cn_probe_y qt
scoreboard players set #cn_connector qt 0
scoreboard players set #cn_connector_matches qt 0
data modify storage quiet_trace:campaign network.conflictProbe.connectorId set value 0
data modify storage quiet_trace:campaign network.conflictProbe.connectorX set value 0
data modify storage quiet_trace:campaign network.conflictProbe.connectorY set value 0
data modify storage quiet_trace:campaign network.conflictProbe.connectorZ set value 0
data modify storage quiet_trace:campaign network.connectorTag set value {slot:0,x:0,z:0}
execute store result storage quiet_trace:campaign network.connectorTag.x int 1 run scoreboard players get #cn_probe_x qt
execute store result storage quiet_trace:campaign network.connectorTag.z int 1 run scoreboard players get #cn_probe_z qt
function quiet_trace:geography/campaign/network/conflict/tag_walk_connector with storage quiet_trace:campaign network.connectorTag
data modify storage quiet_trace:campaign network.connectorTag.slot set value 1
function quiet_trace:geography/campaign/network/conflict/tag_walk_connector with storage quiet_trace:campaign network.connectorTag
execute store result storage quiet_trace:campaign network.conflictProbe.edge int 1 run scoreboard players get #cn_edge qt
execute store result storage quiet_trace:campaign network.conflictProbe.from int 1 run scoreboard players get #cn_walk_from qt
execute store result storage quiet_trace:campaign network.conflictProbe.to int 1 run scoreboard players get #cn_walk_to qt
data modify storage quiet_trace:campaign network.conflictProbe.routeType set value "trail"
function quiet_trace:geography/campaign/network/conflict/align_walk_connector with storage quiet_trace:campaign network.conflictProbe
function quiet_trace:geography/campaign/network/conflict/check_pedestrian with storage quiet_trace:campaign network.conflictProbe
execute if score #cn_connector_matches qt matches 2 run scoreboard players set #cn_conflict qt 1
execute if score #cn_conflict qt matches 1 run return run function quiet_trace:geography/campaign/network/blocked
function quiet_trace:geography/campaign/network/conflict/commit_pedestrian with storage quiet_trace:campaign network.conflictProbe
function quiet_trace:geography/campaign/network/conflict/scan_walk_supports with storage quiet_trace:campaign network.conflictProbe
execute if score #cn_state qt matches 2 run return 0
scoreboard players add #cn_probe_index qt 1
