# An exact prior site-port reservation may define the shared junction elevation.
# Alignment is permitted only when the changed point stays within one block of
# the measured point and both adjacent route samples retain walkable grade.
scoreboard players set #cn_align_found qt 0
$execute store success score #cn_align_found qt run data get storage quiet_trace:campaign network.reservations[{x:$(x),z:$(z),role:"surface",routeType:"trail",connectorId:$(connectorId),connectorX:$(connectorX),connectorY:$(connectorY),connectorZ:$(connectorZ)}].y
execute unless score #cn_align_found qt matches 1 run return 0
$execute store result score #cn_align_target_surface qt run data get storage quiet_trace:campaign network.reservations[{x:$(x),z:$(z),role:"surface",routeType:"trail",connectorId:$(connectorId),connectorX:$(connectorX),connectorY:$(connectorY),connectorZ:$(connectorZ)}].y
scoreboard players operation #cn_align_target_foot qt = #cn_align_target_surface qt
scoreboard players add #cn_align_target_foot qt 1
execute store result score #cn_align_current_foot qt run data get storage quiet_trace:campaign network.conflictProbe.footY
scoreboard players operation #cn_align_delta qt = #cn_align_target_foot qt
scoreboard players operation #cn_align_delta qt -= #cn_align_current_foot qt
execute if score #cn_align_delta qt matches 0 run return 0
execute unless score #cn_align_delta qt matches -1..1 run return 0
scoreboard players operation #cn_align_prev_index qt = #cn_probe_index qt
scoreboard players remove #cn_align_prev_index qt 1
scoreboard players operation #cn_align_next_index qt = #cn_probe_index qt
scoreboard players add #cn_align_next_index qt 1
execute store result storage quiet_trace:campaign network.conflictProbe.prevIndex int 1 run scoreboard players get #cn_align_prev_index qt
execute store result storage quiet_trace:campaign network.conflictProbe.nextIndex int 1 run scoreboard players get #cn_align_next_index qt
execute store result storage quiet_trace:campaign network.conflictProbe.targetFootY int 1 run scoreboard players get #cn_align_target_foot qt
$execute store result score #cn_align_prev_y qt run data get storage quiet_trace:campaign walk.path[$(prevIndex)].y
$execute store result score #cn_align_next_y qt run data get storage quiet_trace:campaign walk.path[$(nextIndex)].y
scoreboard players operation #cn_align_prev_delta qt = #cn_align_target_foot qt
scoreboard players operation #cn_align_prev_delta qt -= #cn_align_prev_y qt
scoreboard players operation #cn_align_next_delta qt = #cn_align_target_foot qt
scoreboard players operation #cn_align_next_delta qt -= #cn_align_next_y qt
execute unless score #cn_align_prev_delta qt matches -1..1 run return 0
execute unless score #cn_align_next_delta qt matches -1..1 run return 0
$data modify storage quiet_trace:campaign walk.path[$(index)].y set from storage quiet_trace:campaign network.conflictProbe.targetFootY
data modify storage quiet_trace:campaign network.conflictProbe.footY set from storage quiet_trace:campaign network.conflictProbe.targetFootY
execute store result storage quiet_trace:campaign network.conflictProbe.surfaceY int 1 run scoreboard players get #cn_align_target_surface qt
execute store result storage quiet_trace:campaign network.conflictProbe.clearY0 int 1 run scoreboard players get #cn_align_target_foot qt
scoreboard players operation #cn_align_clear qt = #cn_align_target_foot qt
scoreboard players add #cn_align_clear qt 1
execute store result storage quiet_trace:campaign network.conflictProbe.clearY1 int 1 run scoreboard players get #cn_align_clear qt
scoreboard players add #cn_align_clear qt 1
execute store result storage quiet_trace:campaign network.conflictProbe.clearY2 int 1 run scoreboard players get #cn_align_clear qt
data modify storage quiet_trace:campaign network.conflictProbe.connectorAligned set value 1
