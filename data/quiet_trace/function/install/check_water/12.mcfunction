# Screen the complete archive envelope for shallow shoreline and excessive drops.
# Heights are sampled locally; deep water and unsupported edges are rejected.
scoreboard players set #qt_site_wet qt 0
scoreboard players set #qt_site_unsafe qt 0
execute positioned ~-12 ~ ~-18 if block ~ ~-15 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~-18 if block ~ ~-15 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~-18 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~ ~-18 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~-8 if block ~ ~-15 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~-8 if block ~ ~-15 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~-8 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~ ~-8 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~2 if block ~ ~-15 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~2 if block ~ ~-15 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~2 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~ ~2 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~12 if block ~ ~-15 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~12 if block ~ ~-15 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~-12 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~-18 if block ~ ~-15 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~-18 if block ~ ~-15 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~-18 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~ ~-18 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~-8 if block ~ ~-15 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~-8 if block ~ ~-15 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~-8 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~ ~-8 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~2 if block ~ ~-15 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~2 if block ~ ~-15 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~2 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~ ~2 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~12 if block ~ ~-15 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~12 if block ~ ~-15 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~0 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~-18 if block ~ ~-15 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~-18 if block ~ ~-15 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~-18 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~15 ~ ~-18 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~-8 if block ~ ~-15 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~-8 if block ~ ~-15 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~-8 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~15 ~ ~-8 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~2 if block ~ ~-15 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~2 if block ~ ~-15 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~2 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~15 ~ ~2 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~12 if block ~ ~-15 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~12 if block ~ ~-15 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~15 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~-18 if block ~ ~-15 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~-18 if block ~ ~-15 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~-18 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~30 ~ ~-18 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~-8 if block ~ ~-15 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~-8 if block ~ ~-15 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~-8 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~30 ~ ~-8 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~2 if block ~ ~-15 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~2 if block ~ ~-15 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~2 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~30 ~ ~2 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~12 if block ~ ~-15 ~ minecraft:air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~12 if block ~ ~-15 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:water run scoreboard players set #qt_site_wet qt 1
execute positioned ~30 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-5 ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~-18 if block ~ ~-15 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~-18 if block ~ ~-15 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~-18 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~-8 if block ~ ~-15 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~-8 if block ~ ~-15 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~-8 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~2 if block ~ ~-15 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~2 if block ~ ~-15 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~2 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~12 if block ~ ~-15 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~12 if block ~ ~-15 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~-18 if block ~ ~-15 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~-18 if block ~ ~-15 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~-18 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~-8 if block ~ ~-15 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~-8 if block ~ ~-15 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~-8 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~2 if block ~ ~-15 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~2 if block ~ ~-15 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~2 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~12 if block ~ ~-15 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~12 if block ~ ~-15 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~-18 if block ~ ~-15 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~-18 if block ~ ~-15 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~-18 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~-8 if block ~ ~-15 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~-8 if block ~ ~-15 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~-8 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~2 if block ~ ~-15 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~2 if block ~ ~-15 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~2 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~12 if block ~ ~-15 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~12 if block ~ ~-15 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~-18 if block ~ ~-15 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~-18 if block ~ ~-15 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~-18 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~-8 if block ~ ~-15 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~-8 if block ~ ~-15 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~-8 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~2 if block ~ ~-15 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~2 if block ~ ~-15 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~2 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~12 if block ~ ~-15 ~ minecraft:cave_air run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~12 if block ~ ~-15 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~ ~12 positioned over motion_blocking_no_leaves if block ~ ~-1 ~ minecraft:lava run scoreboard players set #qt_site_unsafe qt 1
# Surface water below the terrace is sealed by place/12. Reject water above its datum.
execute positioned ~-12 ~0 ~-18 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~2 ~-18 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~4 ~-18 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~0 ~-8 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~2 ~-8 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~4 ~-8 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~0 ~2 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~2 ~2 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~4 ~2 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~0 ~12 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~2 ~12 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~-12 ~4 ~12 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~0 ~-18 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~2 ~-18 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~4 ~-18 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~0 ~-8 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~2 ~-8 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~4 ~-8 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~0 ~2 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~2 ~2 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~4 ~2 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~0 ~12 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~2 ~12 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~0 ~4 ~12 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~0 ~-18 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~2 ~-18 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~4 ~-18 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~0 ~-8 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~2 ~-8 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~4 ~-8 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~0 ~2 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~2 ~2 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~4 ~2 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~0 ~12 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~2 ~12 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~15 ~4 ~12 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~0 ~-18 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~2 ~-18 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~4 ~-18 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~0 ~-8 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~2 ~-8 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~4 ~-8 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~0 ~2 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~2 ~2 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~4 ~2 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~0 ~12 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~2 ~12 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute positioned ~30 ~4 ~12 if block ~ ~ ~ minecraft:water run scoreboard players set #qt_site_unsafe qt 1
execute if score #qt_site_unsafe qt matches 0 run function quiet_trace:install/place/12
