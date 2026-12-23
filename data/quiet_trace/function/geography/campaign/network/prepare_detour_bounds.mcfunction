# The final bounded terrain candidate may need to avoid a terrain obstruction
# and an authored site encountered on the same edge. Preserve both records;
# union their envelopes before the ordinary route scanner samples any cell.
execute unless data storage quiet_trace:campaign network.terrainObstacle.bounds if data storage quiet_trace:campaign network.detourSite.bounds run data modify storage quiet_trace:campaign walk.detour.bounds set from storage quiet_trace:campaign network.detourSite.bounds
execute unless data storage quiet_trace:campaign network.terrainObstacle.bounds if data storage quiet_trace:campaign network.detourSite.bounds run return 0
execute unless data storage quiet_trace:campaign network.terrainObstacle.bounds run return 0
data modify storage quiet_trace:campaign walk.detour.bounds set from storage quiet_trace:campaign network.terrainObstacle.bounds
execute unless data storage quiet_trace:campaign network.detourSite.bounds run return 0

execute store result score #cw_merge_minx qt run data get storage quiet_trace:campaign walk.detour.bounds.minX
execute store result score #cw_merge_maxx qt run data get storage quiet_trace:campaign walk.detour.bounds.maxX
execute store result score #cw_merge_minz qt run data get storage quiet_trace:campaign walk.detour.bounds.minZ
execute store result score #cw_merge_maxz qt run data get storage quiet_trace:campaign walk.detour.bounds.maxZ
execute store result score #cw_site_minx qt run data get storage quiet_trace:campaign network.detourSite.bounds.minX
execute store result score #cw_site_maxx qt run data get storage quiet_trace:campaign network.detourSite.bounds.maxX
execute store result score #cw_site_minz qt run data get storage quiet_trace:campaign network.detourSite.bounds.minZ
execute store result score #cw_site_maxz qt run data get storage quiet_trace:campaign network.detourSite.bounds.maxZ

execute if score #cw_site_minx qt < #cw_merge_minx qt run scoreboard players operation #cw_merge_minx qt = #cw_site_minx qt
execute if score #cw_site_maxx qt > #cw_merge_maxx qt run scoreboard players operation #cw_merge_maxx qt = #cw_site_maxx qt
execute if score #cw_site_minz qt < #cw_merge_minz qt run scoreboard players operation #cw_merge_minz qt = #cw_site_minz qt
execute if score #cw_site_maxz qt > #cw_merge_maxz qt run scoreboard players operation #cw_merge_maxz qt = #cw_site_maxz qt

execute store result storage quiet_trace:campaign walk.detour.bounds.minX int 1 run scoreboard players get #cw_merge_minx qt
execute store result storage quiet_trace:campaign walk.detour.bounds.maxX int 1 run scoreboard players get #cw_merge_maxx qt
execute store result storage quiet_trace:campaign walk.detour.bounds.minZ int 1 run scoreboard players get #cw_merge_minz qt
execute store result storage quiet_trace:campaign walk.detour.bounds.maxZ int 1 run scoreboard players get #cw_merge_maxz qt
