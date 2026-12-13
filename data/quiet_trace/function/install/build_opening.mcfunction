# Opening camp preparation. Execution position is the ground surface at the player's X/Z.
# Keep trees outside this small clearing; remove logs, canopy leaves and hanging vines only in the camp envelope.
execute unless block ~ ~-1 ~ minecraft:water run forceload add ~ ~
fill ~-12 ~ ~-12 ~12 ~40 ~12 minecraft:air replace #minecraft:logs
fill ~-13 ~ ~-13 ~13 ~40 ~13 minecraft:air replace #minecraft:leaves
fill ~-13 ~ ~-13 ~13 ~40 ~13 minecraft:air replace minecraft:vine
fill ~-13 ~ ~-13 ~13 ~40 ~13 minecraft:air replace minecraft:weeping_vines
fill ~-13 ~ ~-13 ~13 ~40 ~13 minecraft:air replace minecraft:weeping_vines_plant
fill ~-13 ~ ~-13 ~13 ~40 ~13 minecraft:air replace minecraft:twisting_vines
fill ~-13 ~ ~-13 ~13 ~40 ~13 minecraft:air replace minecraft:twisting_vines_plant
fill ~-13 ~ ~-13 ~13 ~40 ~13 minecraft:air replace minecraft:cave_vines
fill ~-13 ~ ~-13 ~13 ~40 ~13 minecraft:air replace minecraft:cave_vines_plant
# Clear the actual camp volume: this cuts down one- and two-block rises inside the footprint.
fill ~-9 ~ ~-8 ~9 ~2 ~8 minecraft:air
# Two-course footing backs the level camp pad across shallow dips.
fill ~-9 ~-2 ~-8 ~9 ~-1 ~8 minecraft:cobbled_deepslate
summon minecraft:marker ~ ~ ~ {Tags:["qt_origin","qt_first_camp"]}
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s run function quiet_trace:sites/field_camp/build
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s run function quiet_trace:sites/origin/build
