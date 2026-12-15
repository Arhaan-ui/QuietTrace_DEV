execute if score #route_late qt matches 1 run return run scoreboard players set #route_axis qt 3
scoreboard players add #route_axis qt 1
execute if score #route_axis qt matches 1 if score #route_zsrc qt matches 0 run scoreboard players set #route_axis qt 2
execute if score #route_axis qt matches 1 run function quiet_trace:install/route_stage/vertical_range
execute if score #route_axis qt matches 2 run scoreboard players set #route_cursor qt -404
execute if score #route_axis qt matches 2 run scoreboard players set #route_end qt -45
