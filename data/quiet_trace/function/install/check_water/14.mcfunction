# Site 14: sample the whole approach footprint for water/lava, then screen the room depth for open caves.
scoreboard players set #qt_site_wet qt 0
scoreboard players set #qt_site_cave qt 0
scoreboard players set #qt_cave_air qt 0
# Surface water away from the shaft is acceptable only with intact underground cover.
# Seal shallow shoreline around the entrance before excavation. Reject deep water and lava.
scoreboard players set #qt_shaft_wet qt 0
execute positioned ~-5 ~ ~-46 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-5 ~ ~-46 positioned over motion_blocking_no_leaves if block ~ ~-33 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~-5 ~ ~-46 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-5 ~ ~-37 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-5 ~ ~-37 positioned over motion_blocking_no_leaves if block ~ ~-33 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~-5 ~ ~-37 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-5 ~ ~-27 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-5 ~ ~-27 positioned over motion_blocking_no_leaves if block ~ ~-33 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~-5 ~ ~-27 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~ ~-46 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~ ~-46 positioned over motion_blocking_no_leaves if block ~ ~-33 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~ ~-46 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~ ~-37 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~ ~-37 positioned over motion_blocking_no_leaves if block ~ ~-33 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~ ~-37 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~ ~-27 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~ ~-27 positioned over motion_blocking_no_leaves if block ~ ~-33 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~ ~-27 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~5 ~ ~-46 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~5 ~ ~-46 positioned over motion_blocking_no_leaves if block ~ ~-33 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~5 ~ ~-46 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~5 ~ ~-37 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~5 ~ ~-37 positioned over motion_blocking_no_leaves if block ~ ~-33 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~5 ~ ~-37 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~5 ~ ~-27 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~5 ~ ~-27 positioned over motion_blocking_no_leaves if block ~ ~-33 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~5 ~ ~-27 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-24 ~-40 ~-24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~-24 ~-40 ~-24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-24 ~-32 ~-24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-24 ~-32 ~-24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-24 ~-24 ~-24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-24 ~-24 ~-24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-24 ~-40 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~-24 ~-40 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-24 ~-32 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-24 ~-32 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-24 ~-24 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-24 ~-24 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-24 ~-40 ~24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~-24 ~-40 ~24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-24 ~-32 ~24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-24 ~-32 ~24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-24 ~-24 ~24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-24 ~-24 ~24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~-40 ~-24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~-40 ~-24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~-32 ~-24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-12 ~-32 ~-24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~-24 ~-24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-12 ~-24 ~-24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~-40 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~-40 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~-32 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-12 ~-32 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~-24 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-12 ~-24 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~-40 ~24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~-40 ~24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~-32 ~24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-12 ~-32 ~24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~-24 ~24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~-12 ~-24 ~24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~-40 ~-24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~-40 ~-24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~-32 ~-24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~-32 ~-24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~-24 ~-24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~-24 ~-24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~-40 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~-40 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~-32 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~-32 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~-24 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~-24 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~-40 ~24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~-40 ~24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~-32 ~24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~-32 ~24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~-24 ~24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~0 ~-24 ~24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~12 ~-40 ~-24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~12 ~-40 ~-24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~12 ~-32 ~-24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~12 ~-32 ~-24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~12 ~-24 ~-24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~12 ~-24 ~-24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~12 ~-40 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~12 ~-40 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~12 ~-32 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~12 ~-32 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~12 ~-24 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~12 ~-24 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~12 ~-40 ~24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~12 ~-40 ~24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~12 ~-32 ~24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~12 ~-32 ~24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~12 ~-24 ~24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~12 ~-24 ~24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~24 ~-40 ~-24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~24 ~-40 ~-24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~24 ~-32 ~-24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~24 ~-32 ~-24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~24 ~-24 ~-24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~24 ~-24 ~-24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~24 ~-40 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~24 ~-40 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~24 ~-32 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~24 ~-32 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~24 ~-24 ~0 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~24 ~-24 ~0 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~24 ~-40 ~24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~24 ~-40 ~24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~24 ~-32 ~24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~24 ~-32 ~24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
execute positioned ~24 ~-24 ~24 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_shaft_wet qt 1
execute positioned ~24 ~-24 ~24 if block ~ ~ ~ minecraft:lava run scoreboard players set #qt_site_wet qt 1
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
execute if score #qt_cave_air qt matches 14.. run scoreboard players set #qt_site_cave qt 1
execute unless score #qt_site_wet qt matches 1 unless score #qt_site_cave qt matches 1 run function quiet_trace:install/place/14
