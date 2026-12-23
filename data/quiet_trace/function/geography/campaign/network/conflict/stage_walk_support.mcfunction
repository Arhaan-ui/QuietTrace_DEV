data modify storage quiet_trace:campaign network.supportCell set value {x:0,y:0,z:0,role:"support",routeType:"trail",connectorId:0}
execute store result storage quiet_trace:campaign network.supportCell.x int 1 run data get storage quiet_trace:campaign network.supportProbe.x
execute store result storage quiet_trace:campaign network.supportCell.z int 1 run data get storage quiet_trace:campaign network.supportProbe.z
execute store result score #cn_support_y qt run data get storage quiet_trace:campaign network.supportProbe.footY
execute store result score #cn_support_delta qt run data get storage quiet_trace:campaign network.supportProbe.offset
scoreboard players operation #cn_support_y qt += #cn_support_delta qt
execute store result storage quiet_trace:campaign network.supportCell.y int 1 run scoreboard players get #cn_support_y qt
execute store result storage quiet_trace:campaign network.supportCell.edge int 1 run data get storage quiet_trace:campaign network.supportProbe.edge
function quiet_trace:geography/campaign/network/conflict/check_walk_support with storage quiet_trace:campaign network.supportCell
execute if score #cn_conflict qt matches 1 run data modify storage quiet_trace:campaign network.conflictCell set from storage quiet_trace:campaign network.supportCell
execute if score #cn_conflict qt matches 1 run data modify storage quiet_trace:campaign network.conflictCell.against set value "accepted_route_reservation"
execute if score #cn_conflict qt matches 1 run data modify storage quiet_trace:campaign network.conflictValidation set value "conflict"
execute if score #cn_conflict qt matches 1 run return run function quiet_trace:geography/campaign/network/blocked
data modify storage quiet_trace:campaign network.candidateReservation append from storage quiet_trace:campaign network.supportCell
