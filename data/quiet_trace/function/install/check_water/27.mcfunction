# Dry footprint, surface stair throat, deep cavern and rail-datum screening.
scoreboard players set #qt_site_wet qt 0
scoreboard players set #qt_shaft_wet qt 0
scoreboard players set #qt_site_cave qt 0
scoreboard players set #qt_cave_air qt 0
# Probe the surface through-line and the real shaft landing. The removed stair is outside this footprint.
execute unless score #qt_site_wet qt matches 1 positioned ~-48 ~ ~ positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-48 ~ ~ positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-32 ~ ~ positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-32 ~ ~ positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-16 ~ ~ positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-16 ~ ~ positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~ ~ ~ positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~ ~ ~ positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~16 ~ ~ positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~16 ~ ~ positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~32 ~ ~ positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~32 ~ ~ positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~48 ~ ~ positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~48 ~ ~ positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~9 ~ ~-18 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~9 ~ ~-18 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~12 ~ ~-18 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~12 ~ ~-18 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~15 ~ ~-18 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~15 ~ ~-18 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~9 ~ ~-5 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~9 ~ ~-5 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~15 ~ ~-5 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~15 ~ ~-5 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-24 ~-28 ~-20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-28 ~-20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-28 ~-20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-28 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-28 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-28 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-28 ~20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-28 ~20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-28 ~20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-28 ~-20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-28 ~-20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-28 ~-20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-28 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-28 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-28 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-28 ~20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-28 ~20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-28 ~20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-28 ~-20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-28 ~-20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-28 ~-20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-28 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-28 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-28 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-28 ~20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-28 ~20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-28 ~20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-28 ~-20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-28 ~-20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-28 ~-20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-28 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-28 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-28 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-28 ~20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-28 ~20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-28 ~20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-28 ~-20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-28 ~-20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-28 ~-20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-28 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-28 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-28 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-28 ~20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-28 ~20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-28 ~20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-40 ~-20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-40 ~-20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-40 ~-20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-40 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-40 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-40 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-40 ~20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-40 ~20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-40 ~20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-40 ~-20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-40 ~-20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-40 ~-20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-40 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-40 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-40 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-40 ~20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-40 ~20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-40 ~20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~-20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~-20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~-20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-40 ~-20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-40 ~-20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-40 ~-20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-40 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-40 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-40 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-40 ~20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-40 ~20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-40 ~20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-40 ~-20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-40 ~-20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-40 ~-20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-40 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-40 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-40 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-40 ~20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-40 ~20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-40 ~20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-34 ~-20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-34 ~-20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-34 ~-20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-34 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-34 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-34 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-34 ~20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-34 ~20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-34 ~20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-34 ~-20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-34 ~-20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-34 ~-20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-34 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-34 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-34 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-34 ~20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-34 ~20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-34 ~20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-34 ~-20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-34 ~-20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-34 ~-20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-34 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-34 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-34 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-34 ~20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-34 ~20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-34 ~20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-34 ~-20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-34 ~-20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-34 ~-20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-34 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-34 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-34 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-34 ~20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-34 ~20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-34 ~20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-34 ~-20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-34 ~-20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-34 ~-20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-34 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-34 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-34 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-34 ~20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-34 ~20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-34 ~20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-48 ~-20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-48 ~-20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-48 ~-20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-48 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-48 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-48 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-48 ~20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-48 ~20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-24 ~-48 ~20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-48 ~-20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-48 ~-20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-48 ~-20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-48 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-48 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-48 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-48 ~20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-48 ~20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-12 ~-48 ~20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-48 ~-20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-48 ~-20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-48 ~-20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-48 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-48 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-48 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-48 ~20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-48 ~20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-48 ~20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-48 ~-20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-48 ~-20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-48 ~-20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-48 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-48 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-48 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-48 ~20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-48 ~20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~12 ~-48 ~20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-48 ~-20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-48 ~-20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-48 ~-20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-48 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-48 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-48 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-48 ~20 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-48 ~20 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~24 ~-48 ~20 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
# DEEP AQUIFER LIQUID SCREEN — reject a water/lava layer beneath the candidate chamber.
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-28 ~-20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-28 ~-20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-28 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-28 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-28 ~20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-28 ~20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-28 ~-20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-28 ~-20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-28 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-28 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-28 ~20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-28 ~20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-28 ~-20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-28 ~-20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-28 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-28 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-28 ~20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-28 ~20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-40 ~-20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-40 ~-20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-40 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-40 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-40 ~20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-40 ~20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-40 ~-20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-40 ~-20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-40 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-40 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-40 ~20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-40 ~20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-40 ~-20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-40 ~-20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-40 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-40 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-40 ~20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-40 ~20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-34 ~-20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-34 ~-20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-34 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-34 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-34 ~20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-34 ~20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-34 ~-20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-34 ~-20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-34 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-34 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-34 ~20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-34 ~20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-34 ~-20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-34 ~-20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-34 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-34 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-34 ~20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-34 ~20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-48 ~-20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-48 ~-20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-48 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-48 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-48 ~20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~-24 ~-48 ~20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-48 ~-20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-48 ~-20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-48 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-48 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-48 ~20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~0 ~-48 ~20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-48 ~-20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-48 ~-20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-48 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-48 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-48 ~20 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 positioned ~24 ~-48 ~20 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
# ACTUAL BUILD DATUM CAVE SCREEN — probe the exact chamber/rail Y, between the upper and lower water bands.
execute positioned ~-18 ~-40 ~-12 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~-12 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~-12 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~-6 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~-6 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~-6 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~6 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~6 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~6 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~12 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~12 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-18 ~-40 ~12 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~-12 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~-12 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~-12 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~-6 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~-6 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~-6 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~6 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~6 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~6 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~12 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~12 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~-9 ~-40 ~12 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~-12 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~-12 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~-12 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~-6 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~-6 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~-6 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~6 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~6 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~6 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~12 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~12 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~0 ~-40 ~12 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~-12 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~-12 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~-12 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~-6 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~-6 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~-6 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~6 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~6 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~6 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~12 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~12 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~9 ~-40 ~12 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~-12 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~-12 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~-12 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~-6 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~-6 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~-6 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~0 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~0 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~0 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~6 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~6 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~6 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~12 if block ~ ~ ~ minecraft:air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~12 if block ~ ~ ~ minecraft:cave_air run scoreboard players add #qt_cave_air qt 1
execute positioned ~18 ~-40 ~12 if block ~ ~ ~ minecraft:void_air run scoreboard players add #qt_cave_air qt 1
summon minecraft:marker ~ ~-40 ~ {Tags:["qt_candidate_probe"]}
execute store result score #candidate_rail_y qt run data get entity @e[type=minecraft:marker,tag=qt_candidate_probe,limit=1] Pos[1] 1
kill @e[type=minecraft:marker,tag=qt_candidate_probe,limit=1]
scoreboard players operation #height_delta qt = #candidate_rail_y qt
scoreboard players operation #height_delta qt -= #prev_rail_y qt
execute if score #height_delta qt matches 65.. run scoreboard players set #qt_site_cave qt 1
execute if score #height_delta qt matches ..-65 run scoreboard players set #qt_site_cave qt 1
execute if score #qt_cave_air qt matches 36.. run scoreboard players set #qt_shaft_wet qt 1
# Sample actual wing foundations and the hatch-to-rail landing. Retain the existing cave and grade guards.
execute unless score #qt_site_wet qt matches 1 if block ~-56 ~-43 ~7 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~-56 ~-43 ~7 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~-56 ~-43 ~20 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~-56 ~-43 ~20 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~-56 ~-37 ~7 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~-56 ~-37 ~7 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~-56 ~-37 ~20 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~-56 ~-37 ~20 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~56 ~-43 ~-20 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~56 ~-43 ~-20 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~56 ~-43 ~-7 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~56 ~-43 ~-7 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~56 ~-35 ~-20 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~56 ~-35 ~-20 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~56 ~-35 ~-7 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~56 ~-35 ~-7 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~9 ~-36 ~-22 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~9 ~-36 ~-22 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~11 ~-36 ~-18 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~11 ~-36 ~-18 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~15 ~-36 ~-15 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~15 ~-36 ~-15 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~9 ~-28 ~-22 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~9 ~-28 ~-22 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~11 ~-28 ~-18 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~11 ~-28 ~-18 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~15 ~-28 ~-15 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~15 ~-28 ~-15 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~9 ~-20 ~-22 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~9 ~-20 ~-22 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~11 ~-20 ~-18 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~11 ~-20 ~-18 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~15 ~-20 ~-15 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~15 ~-20 ~-15 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~9 ~-12 ~-22 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~9 ~-12 ~-22 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~11 ~-12 ~-18 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~11 ~-12 ~-18 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~15 ~-12 ~-15 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~15 ~-12 ~-15 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~9 ~-4 ~-22 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~9 ~-4 ~-22 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~11 ~-4 ~-18 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~11 ~-4 ~-18 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~15 ~-4 ~-15 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~15 ~-4 ~-15 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~9 ~ ~-22 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~9 ~ ~-22 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~11 ~ ~-18 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~11 ~ ~-18 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~15 ~ ~-15 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~15 ~ ~-15 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~9 ~-1 ~-17 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~9 ~-1 ~-17 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~15 ~-1 ~-17 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~15 ~-1 ~-17 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~9 ~-1 ~-4 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~9 ~-1 ~-4 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~15 ~-1 ~-4 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~15 ~-1 ~-4 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~12 ~-1 ~-3 minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute unless score #qt_site_wet qt matches 1 if block ~12 ~-1 ~-3 minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute if score #candidate_rail_y qt matches ..-5 run scoreboard players set #qt_site_cave qt 1
execute if score #qt_shaft_wet qt matches 1 run function quiet_trace:install/terrain/check_caisson_grid
execute if score #qt_shaft_wet qt matches 1 if score #qt_bearing_bad qt matches 1 run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 unless score #qt_site_cave qt matches 1 if score #qt_shaft_wet qt matches 1 run function quiet_trace:install/foundation/queue
execute unless score #qt_site_wet qt matches 1 unless score #qt_site_cave qt matches 1 unless score #qt_shaft_wet qt matches 1 run function quiet_trace:install/place/27
