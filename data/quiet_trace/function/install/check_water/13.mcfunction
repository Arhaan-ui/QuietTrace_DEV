# Screen shallow shoreline and underground support around the listening chamber.
scoreboard players set #qt_site_wet qt 0
scoreboard players set #qt_site_unsafe qt 0
execute positioned ~-12 ~ ~-12 if block ~ ~-19 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~-12 if block ~ ~-19 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~-12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~ ~-12 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~0 if block ~ ~-19 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~0 if block ~ ~-19 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~0 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~ ~0 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~12 if block ~ ~-19 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~12 if block ~ ~-19 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~-12 if block ~ ~-19 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~-12 if block ~ ~-19 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~-12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~ ~-12 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~0 if block ~ ~-19 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~0 if block ~ ~-19 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~0 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~ ~0 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~12 if block ~ ~-19 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~12 if block ~ ~-19 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~12 ~ ~-12 if block ~ ~-19 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~12 ~ ~-12 if block ~ ~-19 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~12 ~ ~-12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~12 ~ ~-12 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~12 ~ ~0 if block ~ ~-19 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~12 ~ ~0 if block ~ ~-19 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~12 ~ ~0 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~12 ~ ~0 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~12 ~ ~12 if block ~ ~-19 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~12 ~ ~12 if block ~ ~-19 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~12 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~12 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~-12 if block ~ ~-19 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~-12 if block ~ ~-19 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~-12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~0 if block ~ ~-19 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~0 if block ~ ~-19 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~0 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~12 if block ~ ~-19 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~12 if block ~ ~-19 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~-12 if block ~ ~-19 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~-12 if block ~ ~-19 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~-12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~0 if block ~ ~-19 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~0 if block ~ ~-19 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~0 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~12 if block ~ ~-19 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~12 if block ~ ~-19 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~12 ~ ~-12 if block ~ ~-19 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~12 ~ ~-12 if block ~ ~-19 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~12 ~ ~-12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~12 ~ ~0 if block ~ ~-19 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~12 ~ ~0 if block ~ ~-19 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~12 ~ ~0 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~12 ~ ~12 if block ~ ~-19 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~12 ~ ~12 if block ~ ~-19 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~12 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute if score #qt_site_unsafe qt matches 0 run function quiet_trace:install/place/13
