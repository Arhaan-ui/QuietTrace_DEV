# A single sampled rail point is expanded per tick into its 3x3 corridor,
# three-block clearance, and only the support cells captured by the builder.
data remove storage quiet_trace:campaign network.railPoint
execute store result storage quiet_trace:campaign network.railProbe.index int 1 run scoreboard players get #cn_rail_index qt
function quiet_trace:geography/campaign/network/rail/load_point with storage quiet_trace:campaign network.railProbe
execute unless data storage quiet_trace:campaign network.railPoint.x run scoreboard players set #cn_rail_phase qt 2
execute unless data storage quiet_trace:campaign network.railPoint.x run scoreboard players set #cn_rail_index qt 0
execute unless data storage quiet_trace:campaign network.railPoint.x run return 0
execute store result score #cn_rail_x qt run data get storage quiet_trace:campaign network.railPoint.x
execute store result score #cn_rail_y qt run data get storage quiet_trace:campaign network.railPoint.y
execute store result score #cn_rail_z qt run data get storage quiet_trace:campaign network.railPoint.z
scoreboard players set #cn_rail_bad qt 0
function quiet_trace:geography/campaign/network/rail/scan_point
function quiet_trace:geography/campaign/network/rail/stage_supports
execute if score #cn_rail_bad qt matches 1 run scoreboard players set #cn_conflict qt 1
execute if score #cn_conflict qt matches 1 run return run function quiet_trace:geography/campaign/network/blocked
scoreboard players add #cn_rail_index qt 1
