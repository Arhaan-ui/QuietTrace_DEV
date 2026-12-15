scoreboard players set #nc_state qt 4
data modify storage quiet_trace:north_cut candidate.status set value "building"
# Pad and two pedestrian approaches stay inside the published envelope.
fill ~-24 ~-16 ~-16 ~23 ~-1 ~15 minecraft:cobbled_deepslate
fill ~-24 ~0 ~-16 ~23 ~15 ~15 minecraft:air
fill ~-24 ~0 ~-16 ~23 ~15 ~15 minecraft:air replace #minecraft:logs
fill ~-24 ~16 ~-16 ~23 ~31 ~15 minecraft:air replace #minecraft:logs
fill ~-24 ~0 ~-16 ~23 ~15 ~15 minecraft:air replace #minecraft:leaves
fill ~-24 ~16 ~-16 ~23 ~31 ~15 minecraft:air replace #minecraft:leaves
fill ~-24 ~0 ~-16 ~23 ~3 ~15 minecraft:air replace minecraft:snow
fill ~-22 ~-4 ~-10 ~13 ~-2 ~8 minecraft:cobbled_deepslate
fill ~-22 ~-1 ~-10 ~13 ~-1 ~8 minecraft:gravel
fill ~-12 ~-4 ~-16 ~-10 ~-2 ~-11 minecraft:cobbled_deepslate
fill ~-12 ~-1 ~-16 ~-10 ~-1 ~-11 minecraft:coarse_dirt
fill ~1 ~-4 ~9 ~3 ~-2 ~15 minecraft:cobbled_deepslate
fill ~1 ~-1 ~9 ~3 ~-1 ~15 minecraft:coarse_dirt
function quiet_trace:sites/station/build
fill ~-12 ~0 ~-10 ~-10 ~0 ~-7 minecraft:polished_andesite
fill ~-12 ~1 ~-10 ~-10 ~2 ~-6 minecraft:air
fill ~-12 ~3 ~-7 ~-10 ~3 ~-7 minecraft:stripped_dark_oak_log[axis=x]
fill ~1 ~0 ~7 ~3 ~0 ~8 minecraft:polished_andesite
fill ~1 ~1 ~6 ~3 ~2 ~8 minecraft:air
function quiet_trace:geography/north_cut/grade_paths
execute unless block ~ ~1 ~ minecraft:detector_rail run return run function quiet_trace:geography/north_cut/incomplete
execute unless block ~-11 ~1 ~ minecraft:powered_rail run return run function quiet_trace:geography/north_cut/incomplete
execute unless block ~12 ~1 ~ minecraft:polished_deepslate run return run function quiet_trace:geography/north_cut/incomplete
execute unless entity @e[type=minecraft:marker,tag=qt_station,distance=..2] run return run function quiet_trace:geography/north_cut/incomplete
function quiet_trace:geography/north_cut/tickets_remove
scoreboard players set #placed_6 qt 1
scoreboard players set #nc_state qt 5
data modify storage quiet_trace:north_cut candidate.status set value "placed"
