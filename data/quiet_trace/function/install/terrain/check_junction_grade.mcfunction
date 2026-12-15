# The next station must be reachable at the authored rail grade before the
# Junction is committed. The caller has ticketed both surface columns.
execute unless loaded ~ ~ ~ run scoreboard players set #terrain_blocked qt 1
execute positioned ~800 ~ ~ unless loaded ~ ~ ~ run scoreboard players set #terrain_blocked qt 1
execute if score #terrain_blocked qt matches 1 run return 0
summon minecraft:marker ~ ~ ~ {Tags:["qt_grade_probe"]}
execute store result score #junction_surface_y qt run data get entity @e[type=minecraft:marker,tag=qt_grade_probe,limit=1] Pos[1] 1
kill @e[type=minecraft:marker,tag=qt_grade_probe,limit=1]
execute positioned ~800 ~ ~ positioned over motion_blocking_no_leaves run summon minecraft:marker ~ ~ ~ {Tags:["qt_grade_probe"]}
execute store result score #out_surface_y qt run data get entity @e[type=minecraft:marker,tag=qt_grade_probe,limit=1] Pos[1] 1
kill @e[type=minecraft:marker,tag=qt_grade_probe,limit=1]
scoreboard players operation #out_grade_delta qt = #out_surface_y qt
scoreboard players operation #out_grade_delta qt -= #junction_surface_y qt
execute if score #out_grade_delta qt matches 9.. run scoreboard players set #terrain_blocked qt 1
execute if score #out_grade_delta qt matches ..-9 run scoreboard players set #terrain_blocked qt 1
