data modify storage quiet_trace:campaign network.railCell set value {x:0,y:0,z:0,role:"corridor",routeType:"rail",connectorId:0}
execute store result storage quiet_trace:campaign network.railCell.x int 1 run scoreboard players get #cn_cell_x qt
execute store result score #cn_point_y qt run data get storage quiet_trace:campaign network.railPoint.y
scoreboard players operation #cn_cell_y qt = #cn_point_y qt
execute store result storage quiet_trace:campaign network.railCell.y int 1 run scoreboard players get #cn_cell_y qt
execute store result storage quiet_trace:campaign network.railCell.z int 1 run scoreboard players get #cn_cell_z qt
function quiet_trace:geography/campaign/network/rail/stage_cell with storage quiet_trace:campaign network.railCell
scoreboard players operation #cn_cell_y qt = #cn_point_y qt
scoreboard players add #cn_cell_y qt 1
data modify storage quiet_trace:campaign network.railCell.role set value "clearance"
execute store result storage quiet_trace:campaign network.railCell.y int 1 run scoreboard players get #cn_cell_y qt
function quiet_trace:geography/campaign/network/rail/stage_cell with storage quiet_trace:campaign network.railCell
scoreboard players add #cn_cell_y qt 1
execute store result storage quiet_trace:campaign network.railCell.y int 1 run scoreboard players get #cn_cell_y qt
function quiet_trace:geography/campaign/network/rail/stage_cell with storage quiet_trace:campaign network.railCell
scoreboard players add #cn_cell_y qt 1
execute store result storage quiet_trace:campaign network.railCell.y int 1 run scoreboard players get #cn_cell_y qt
function quiet_trace:geography/campaign/network/rail/stage_cell with storage quiet_trace:campaign network.railCell
scoreboard players operation #cn_rail_y qt = #cn_point_y qt
