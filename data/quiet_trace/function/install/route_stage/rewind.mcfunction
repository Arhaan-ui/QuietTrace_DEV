scoreboard players set #route_axis qt 0
scoreboard players set #route_side qt 0
scoreboard players set #route_cursor qt -764
scoreboard players set #route_end qt -396
execute if score #route_late qt matches 1 run scoreboard players set #route_cursor qt 0
execute if score #route_late qt matches 1 run scoreboard players operation #route_cursor qt -= #route_distance qt
execute if score #route_late qt matches 1 run scoreboard players add #route_cursor qt 36
execute if score #route_late qt matches 1 run scoreboard players set #route_end qt -44
scoreboard players set #route_unloaded qt 0
