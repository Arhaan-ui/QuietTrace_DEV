execute if score #conflict_22 qt matches 1 run return 0
# Stage 22: five dry candidate columns; selected Z index is used to route the rail through this site.
execute store result score #prev_rail_y qt run data get entity @e[type=minecraft:marker,tag=qt_freight_lift,limit=1] Pos[1] 1
execute unless score #placed_22 qt matches 1.. run scoreboard players set #candidate_z_idx qt 1
execute unless score #placed_22 qt matches 1.. positioned ~12800 ~ ~4128 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_22 qt matches 1 unless score #placed_22 qt matches 1.. positioned ~12800 ~ ~4128 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/22
execute positioned ~12800 ~ ~4128 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_22 qt matches 1.. if score #candidate_z_idx qt matches 1 positioned ~12800 ~ ~4128 run forceload add ~ ~
execute unless score #placed_22 qt matches 1.. run scoreboard players set #candidate_z_idx qt 2
execute unless score #placed_22 qt matches 1.. positioned ~12800 ~ ~4256 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_22 qt matches 1 unless score #placed_22 qt matches 1.. positioned ~12800 ~ ~4256 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/22
execute positioned ~12800 ~ ~4256 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_22 qt matches 1.. if score #candidate_z_idx qt matches 2 positioned ~12800 ~ ~4256 run forceload add ~ ~
execute unless score #placed_22 qt matches 1.. run scoreboard players set #candidate_z_idx qt 3
execute unless score #placed_22 qt matches 1.. positioned ~12800 ~ ~4000 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_22 qt matches 1 unless score #placed_22 qt matches 1.. positioned ~12800 ~ ~4000 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/22
execute positioned ~12800 ~ ~4000 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_22 qt matches 1.. if score #candidate_z_idx qt matches 3 positioned ~12800 ~ ~4000 run forceload add ~ ~
execute unless score #placed_22 qt matches 1.. run scoreboard players set #candidate_z_idx qt 4
execute unless score #placed_22 qt matches 1.. positioned ~12800 ~ ~4384 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_22 qt matches 1 unless score #placed_22 qt matches 1.. positioned ~12800 ~ ~4384 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/22
execute positioned ~12800 ~ ~4384 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_22 qt matches 1.. if score #candidate_z_idx qt matches 4 positioned ~12800 ~ ~4384 run forceload add ~ ~
execute unless score #placed_22 qt matches 1.. run scoreboard players set #candidate_z_idx qt 5
execute unless score #placed_22 qt matches 1.. positioned ~12800 ~ ~3872 run forceload add ~-64 ~-64 ~63 ~63
execute unless score #conflict_22 qt matches 1 unless score #placed_22 qt matches 1.. positioned ~12800 ~ ~3872 positioned over motion_blocking_no_leaves run function quiet_trace:install/check_water/22
execute positioned ~12800 ~ ~3872 run forceload remove ~-64 ~-64 ~63 ~63
execute if score #placed_22 qt matches 1.. if score #candidate_z_idx qt matches 5 positioned ~12800 ~ ~3872 run forceload add ~ ~
execute if score #placed_22 qt matches 1.. at @s run forceload remove ~ ~
