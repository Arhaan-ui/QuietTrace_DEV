execute if score #route_side qt matches 0 run return run scoreboard players set #route_side qt 1
scoreboard players set #route_side qt 0
execute if score #route_cursor qt = #route_end qt run return run function quiet_trace:install/route_stage/next_axis
scoreboard players add #route_cursor qt 16
execute if score #route_cursor qt > #route_end qt run scoreboard players operation #route_cursor qt = #route_end qt
