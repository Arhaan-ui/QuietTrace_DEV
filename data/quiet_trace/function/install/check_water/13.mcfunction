# Site 13: sample the structure approach/footprint at each local surface height.
# Ordinary hills, dips, exposed stone and uneven ground are allowed; water is not.
scoreboard players set #qt_site_wet qt 0
execute positioned ~ ~ ~ positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~ ~-12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~ ~-12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~12 ~ ~-12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~ ~0 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~12 ~ ~0 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~12 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute unless score #qt_site_wet qt matches 1 run function quiet_trace:install/place/13
