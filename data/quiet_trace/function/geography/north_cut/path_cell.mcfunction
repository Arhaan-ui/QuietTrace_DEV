fill ~ ~-16 ~ ~2 ~-1 ~ minecraft:cobbled_deepslate
fill ~ ~ ~ ~2 ~ ~ minecraft:polished_andesite
fill ~ ~1 ~ ~2 ~3 ~ minecraft:air
execute if score #nc_stair qt matches 1 run function quiet_trace:geography/north_cut/path_stair with storage quiet_trace:north_cut path
