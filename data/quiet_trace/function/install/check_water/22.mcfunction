# Site 22: reject liquid footprint and large open cave at the planned chamber depth.
scoreboard players set #qt_site_wet qt 0
scoreboard players set #qt_site_cave qt 0
# Screen a sealed underground station and its access shaft.
scoreboard players set #qt_shaft_wet qt 0
scoreboard players set #qt_bearing_bad qt 0
execute positioned ~-5 ~ ~-46 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-5 ~ ~-46 positioned over motion_blocking_no_leaves if block ~ ~-33 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-5 ~ ~-46 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-5 ~ ~-37 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-5 ~ ~-37 positioned over motion_blocking_no_leaves if block ~ ~-33 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-5 ~ ~-37 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-5 ~ ~-27 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-5 ~ ~-27 positioned over motion_blocking_no_leaves if block ~ ~-33 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-5 ~ ~-27 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~ ~-46 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~ ~-46 positioned over motion_blocking_no_leaves if block ~ ~-33 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~ ~-46 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~ ~-37 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~ ~-37 positioned over motion_blocking_no_leaves if block ~ ~-33 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~ ~-37 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~ ~-27 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~ ~-27 positioned over motion_blocking_no_leaves if block ~ ~-33 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~ ~-27 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~5 ~ ~-46 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~5 ~ ~-46 positioned over motion_blocking_no_leaves if block ~ ~-33 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~5 ~ ~-46 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~5 ~ ~-37 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~5 ~ ~-37 positioned over motion_blocking_no_leaves if block ~ ~-33 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~5 ~ ~-37 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~5 ~ ~-27 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~5 ~ ~-27 positioned over motion_blocking_no_leaves if block ~ ~-33 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~5 ~ ~-27 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-32 ~-40 ~-32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-32 ~-40 ~-32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-32 ~-32 ~-32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-32 ~-32 ~-32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-32 ~-24 ~-32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-32 ~-24 ~-32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-32 ~-40 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-32 ~-40 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-32 ~-32 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-32 ~-32 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-32 ~-24 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-32 ~-24 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-32 ~-40 ~32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-32 ~-40 ~32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-32 ~-32 ~32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-32 ~-32 ~32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-32 ~-24 ~32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-32 ~-24 ~32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-16 ~-40 ~-32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-16 ~-40 ~-32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-16 ~-32 ~-32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-16 ~-32 ~-32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-16 ~-24 ~-32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-16 ~-24 ~-32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-16 ~-40 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-16 ~-40 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-16 ~-32 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-16 ~-32 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-16 ~-24 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-16 ~-24 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-16 ~-40 ~32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-16 ~-40 ~32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-16 ~-32 ~32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-16 ~-32 ~32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-16 ~-24 ~32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-16 ~-24 ~32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~-40 ~-32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~-40 ~-32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~-32 ~-32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~-32 ~-32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~-24 ~-32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~-24 ~-32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~-40 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~-40 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~-32 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~-32 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~-24 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~-24 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~-40 ~32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~-40 ~32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~-32 ~32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~-32 ~32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~-24 ~32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~-24 ~32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~16 ~-40 ~-32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~16 ~-40 ~-32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~16 ~-32 ~-32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~16 ~-32 ~-32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~16 ~-24 ~-32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~16 ~-24 ~-32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~16 ~-40 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~16 ~-40 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~16 ~-32 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~16 ~-32 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~16 ~-24 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~16 ~-24 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~16 ~-40 ~32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~16 ~-40 ~32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~16 ~-32 ~32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~16 ~-32 ~32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~16 ~-24 ~32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~16 ~-24 ~32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~32 ~-40 ~-32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~32 ~-40 ~-32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~32 ~-32 ~-32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~32 ~-32 ~-32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~32 ~-24 ~-32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~32 ~-24 ~-32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~32 ~-40 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~32 ~-40 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~32 ~-32 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~32 ~-32 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~32 ~-24 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~32 ~-24 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~32 ~-40 ~32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~32 ~-40 ~32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~32 ~-32 ~32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~32 ~-32 ~32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~32 ~-24 ~32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~32 ~-24 ~32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
scoreboard players set #qt_cave_air qt 0
execute positioned ~-18 ~-40 ~-18 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~-18 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~-18 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~-9 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~-9 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~-9 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~9 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~9 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~9 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~18 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~18 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~18 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~-18 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~-18 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~-18 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~-9 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~-9 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~-9 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~9 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~9 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~9 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~18 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~18 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~18 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~-18 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~-18 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~-18 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~-9 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~-9 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~-9 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~9 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~9 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~9 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~18 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~18 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~18 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~-18 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~-18 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~-18 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~-9 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~-9 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~-9 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~9 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~9 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~9 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~18 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~18 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~18 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~-18 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~-18 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~-18 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~-9 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~-9 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~-9 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~9 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~9 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~9 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~18 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~18 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~18 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
summon minecraft:marker ~ ~-40 ~ {Tags:["qt_candidate_probe"]}
execute store result score #candidate_rail_y qt run data get entity @e[type=minecraft:marker,tag=qt_candidate_probe,limit=1] Pos[1] 1
kill @e[type=minecraft:marker,tag=qt_candidate_probe,limit=1]
execute if score #candidate_rail_y qt matches ..-5 run scoreboard players set #qt_site_cave qt 1
scoreboard players operation #height_delta qt = #candidate_rail_y qt
scoreboard players operation #height_delta qt -= #prev_rail_y qt
execute if score #height_delta qt matches 9.. run scoreboard players set #qt_site_cave qt 1
execute if score #height_delta qt matches ..-9 run scoreboard players set #qt_site_cave qt 1
execute if score #qt_cave_air qt matches 14.. run scoreboard players set #qt_shaft_wet qt 1
execute if score #qt_shaft_wet qt matches 1 run function quiet_trace:install/terrain/check_caisson_grid
execute if score #qt_bearing_bad qt matches 1 run scoreboard players set #qt_site_wet qt 1
# Screen the new dry service room envelope for fluid.
execute positioned ~-25 ~-43 ~32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-25 ~-43 ~32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-25 ~-40 ~32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-25 ~-40 ~32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-25 ~-34 ~32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-25 ~-34 ~32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~-43 ~32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-12 ~-43 ~32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~-40 ~32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-12 ~-40 ~32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~-34 ~32 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-12 ~-34 ~32 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-25 ~-43 ~22 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-25 ~-43 ~22 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-25 ~-40 ~22 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-25 ~-40 ~22 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-25 ~-34 ~22 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-25 ~-34 ~22 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~-43 ~22 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-12 ~-43 ~22 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~-40 ~22 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-12 ~-40 ~22 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~-34 ~22 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-12 ~-34 ~22 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 unless score #qt_site_cave qt matches 1 if score #qt_shaft_wet qt matches 1 run function quiet_trace:install/foundation/queue
execute unless score #qt_site_wet qt matches 1 unless score #qt_site_cave qt matches 1 unless score #qt_shaft_wet qt matches 1 run function quiet_trace:install/place/22
