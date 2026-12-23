# Compare a staged cell against every accepted route role. Connector sharing is
# permitted only for the exact rail port cell with the same site ID and type.
scoreboard players set #cn_conflict qt 0
scoreboard players set #cn_connector qt 0
execute store result score #cn_cell_x qt run data get storage quiet_trace:campaign network.railCell.x
execute store result score #cn_cell_y qt run data get storage quiet_trace:campaign network.railCell.y
execute store result score #cn_cell_z qt run data get storage quiet_trace:campaign network.railCell.z
execute store result score #cn_rail_from qt run data get storage quiet_trace:campaign rail_link.from
execute store result score #cn_rail_to qt run data get storage quiet_trace:campaign rail_link.to
execute store result score #cn_rail_ax qt run data get storage quiet_trace:campaign rail_link.a.x
execute store result score #cn_rail_ay qt run data get storage quiet_trace:campaign rail_link.a.y
execute store result score #cn_rail_az qt run data get storage quiet_trace:campaign rail_link.a.z
execute store result score #cn_rail_bx qt run data get storage quiet_trace:campaign rail_link.b.x
execute store result score #cn_rail_by qt run data get storage quiet_trace:campaign rail_link.b.y
execute store result score #cn_rail_bz qt run data get storage quiet_trace:campaign rail_link.b.z
execute if data storage quiet_trace:campaign network.railCell{role:"corridor"} if score #cn_cell_x qt = #cn_rail_ax qt if score #cn_cell_y qt = #cn_rail_ay qt if score #cn_cell_z qt = #cn_rail_az qt run scoreboard players operation #cn_connector qt = #cn_rail_from qt
execute if data storage quiet_trace:campaign network.railCell{role:"corridor"} if score #cn_cell_x qt = #cn_rail_bx qt if score #cn_cell_y qt = #cn_rail_by qt if score #cn_cell_z qt = #cn_rail_bz qt run scoreboard players operation #cn_connector qt = #cn_rail_to qt
execute store result storage quiet_trace:campaign network.railCell.connectorId int 1 run scoreboard players get #cn_connector qt
execute store result storage quiet_trace:campaign network.railCell.edge int 1 run scoreboard players get #cn_edge qt
execute store result storage quiet_trace:campaign network.railCell.from int 1 run scoreboard players get #cn_rail_from qt
execute store result storage quiet_trace:campaign network.railCell.to int 1 run scoreboard players get #cn_rail_to qt
function quiet_trace:geography/campaign/network/rail/check_cell with storage quiet_trace:campaign network.railCell
execute if score #cn_conflict qt matches 1 run data modify storage quiet_trace:campaign network.conflictCell set from storage quiet_trace:campaign network.railCell
execute if score #cn_conflict qt matches 1 run data modify storage quiet_trace:campaign network.conflictCell.against set value "accepted_route_reservation"
execute if score #cn_conflict qt matches 1 run function quiet_trace:geography/campaign/network/rail/record_conflict with storage quiet_trace:campaign network.railCell
execute if score #cn_conflict qt matches 1 run scoreboard players set #cn_rail_bad qt 1
execute if score #cn_conflict qt matches 1 run data modify storage quiet_trace:campaign network.conflictValidation set value "conflict"
execute unless score #cn_conflict qt matches 1 run data modify storage quiet_trace:campaign network.candidateReservation append from storage quiet_trace:campaign network.railCell
