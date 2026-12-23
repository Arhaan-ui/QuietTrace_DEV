execute store result score #cn_support_delta qt run data get storage quiet_trace:campaign network.supportCell.offset
scoreboard players operation #cn_support_y qt = #cn_rail_y qt
scoreboard players operation #cn_support_y qt += #cn_support_delta qt
data modify storage quiet_trace:campaign network.railCell set value {x:0,y:0,z:0,role:"rail_support",routeType:"rail",connectorId:0}
execute store result storage quiet_trace:campaign network.railCell.x int 1 run scoreboard players get #cn_rail_x qt
execute store result storage quiet_trace:campaign network.railCell.y int 1 run scoreboard players get #cn_support_y qt
execute store result storage quiet_trace:campaign network.railCell.z int 1 run scoreboard players get #cn_rail_z qt
execute store result storage quiet_trace:campaign network.railCell.edge int 1 run scoreboard players get #cn_edge qt
execute store result storage quiet_trace:campaign network.railCell.from int 1 run data get storage quiet_trace:campaign rail_link.from
execute store result storage quiet_trace:campaign network.railCell.to int 1 run data get storage quiet_trace:campaign rail_link.to
function quiet_trace:geography/campaign/network/rail/check_cell with storage quiet_trace:campaign network.railCell
execute if score #cn_conflict qt matches 1 run data modify storage quiet_trace:campaign network.conflictCell set from storage quiet_trace:campaign network.railCell
execute if score #cn_conflict qt matches 1 run data modify storage quiet_trace:campaign network.conflictCell.against set value "accepted_route_reservation"
execute if score #cn_conflict qt matches 1 run function quiet_trace:geography/campaign/network/rail/record_conflict with storage quiet_trace:campaign network.railCell
execute if score #cn_conflict qt matches 1 run scoreboard players set #cn_rail_bad qt 1
execute if score #cn_conflict qt matches 1 run data modify storage quiet_trace:campaign network.conflictValidation set value "conflict"
execute unless score #cn_conflict qt matches 1 run data modify storage quiet_trace:campaign network.candidateReservation append from storage quiet_trace:campaign network.railCell
