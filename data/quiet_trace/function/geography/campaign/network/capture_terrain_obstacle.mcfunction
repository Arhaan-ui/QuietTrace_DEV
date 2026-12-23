# Accumulate terrain rejection cells into a conservative X/Z envelope for the
# existing bounded bypass candidates. Each candidate is still sampled normally.
execute unless data storage quiet_trace:campaign network.lastAttempt.point.x run return 0
execute unless data storage quiet_trace:campaign network.lastAttempt.point.z run return 0

# Preserve prior samples only while the active edge is unchanged. Edge advance,
# preflight restart and explicit retry clear this record through their own paths.
scoreboard players set #cw_obstacle_keep qt 0
scoreboard players set #cw_obstacle_edge qt -1
execute if data storage quiet_trace:campaign network.terrainObstacle.edge store result score #cw_obstacle_edge qt run data get storage quiet_trace:campaign network.terrainObstacle.edge
execute if data storage quiet_trace:campaign network.terrainObstacle.bounds.minX if data storage quiet_trace:campaign network.terrainObstacle.bounds.maxX if data storage quiet_trace:campaign network.terrainObstacle.bounds.minZ if data storage quiet_trace:campaign network.terrainObstacle.bounds.maxZ if score #cw_obstacle_edge qt = #cn_edge qt run scoreboard players set #cw_obstacle_keep qt 1
execute if score #cw_obstacle_keep qt matches 1 store result score #cw_old_minx qt run data get storage quiet_trace:campaign network.terrainObstacle.bounds.minX
execute if score #cw_obstacle_keep qt matches 1 store result score #cw_old_maxx qt run data get storage quiet_trace:campaign network.terrainObstacle.bounds.maxX
execute if score #cw_obstacle_keep qt matches 1 store result score #cw_old_minz qt run data get storage quiet_trace:campaign network.terrainObstacle.bounds.minZ
execute if score #cw_obstacle_keep qt matches 1 store result score #cw_old_maxz qt run data get storage quiet_trace:campaign network.terrainObstacle.bounds.maxZ
execute if score #cw_obstacle_keep qt matches 1 if score #cw_old_minx qt > #cw_old_maxx qt run scoreboard players set #cw_obstacle_keep qt 0
execute if score #cw_obstacle_keep qt matches 1 if score #cw_old_minz qt > #cw_old_maxz qt run scoreboard players set #cw_obstacle_keep qt 0

execute store result score #cw_obstacle_x qt run data get storage quiet_trace:campaign network.lastAttempt.point.x
execute store result score #cw_obstacle_z qt run data get storage quiet_trace:campaign network.lastAttempt.point.z
scoreboard players operation #cw_obstacle_minx qt = #cw_obstacle_x qt
scoreboard players remove #cw_obstacle_minx qt 1
scoreboard players operation #cw_obstacle_maxx qt = #cw_obstacle_x qt
scoreboard players add #cw_obstacle_maxx qt 1
scoreboard players operation #cw_obstacle_minz qt = #cw_obstacle_z qt
scoreboard players remove #cw_obstacle_minz qt 1
scoreboard players operation #cw_obstacle_maxz qt = #cw_obstacle_z qt
scoreboard players add #cw_obstacle_maxz qt 1

# Union every rejected 3x3 sample neighborhood for this edge; a later candidate
# cannot forget a prior obstruction merely because it failed elsewhere.
execute if score #cw_obstacle_keep qt matches 1 if score #cw_old_minx qt < #cw_obstacle_minx qt run scoreboard players operation #cw_obstacle_minx qt = #cw_old_minx qt
execute if score #cw_obstacle_keep qt matches 1 if score #cw_old_maxx qt > #cw_obstacle_maxx qt run scoreboard players operation #cw_obstacle_maxx qt = #cw_old_maxx qt
execute if score #cw_obstacle_keep qt matches 1 if score #cw_old_minz qt < #cw_obstacle_minz qt run scoreboard players operation #cw_obstacle_minz qt = #cw_old_minz qt
execute if score #cw_obstacle_keep qt matches 1 if score #cw_old_maxz qt > #cw_obstacle_maxz qt run scoreboard players operation #cw_obstacle_maxz qt = #cw_old_maxz qt

execute unless score #cw_obstacle_keep qt matches 1 run data modify storage quiet_trace:campaign network.terrainObstacle set value {bounds:{},samples:0}
data modify storage quiet_trace:campaign network.terrainObstacle.point set from storage quiet_trace:campaign network.lastAttempt.point
execute store result storage quiet_trace:campaign network.terrainObstacle.edge int 1 run scoreboard players get #cn_edge qt
execute store result storage quiet_trace:campaign network.terrainObstacle.variant int 1 run scoreboard players get #cw_variant qt
execute store result storage quiet_trace:campaign network.terrainObstacle.bounds.minX int 1 run scoreboard players get #cw_obstacle_minx qt
execute store result storage quiet_trace:campaign network.terrainObstacle.bounds.maxX int 1 run scoreboard players get #cw_obstacle_maxx qt
execute store result storage quiet_trace:campaign network.terrainObstacle.bounds.minZ int 1 run scoreboard players get #cw_obstacle_minz qt
execute store result storage quiet_trace:campaign network.terrainObstacle.bounds.maxZ int 1 run scoreboard players get #cw_obstacle_maxz qt
scoreboard players set #cw_obstacle_samples qt 0
execute if score #cw_obstacle_keep qt matches 1 if data storage quiet_trace:campaign network.terrainObstacle.samples store result score #cw_obstacle_samples qt run data get storage quiet_trace:campaign network.terrainObstacle.samples
execute store result storage quiet_trace:campaign network.terrainObstacle.samples int 1 run scoreboard players add #cw_obstacle_samples qt 1
