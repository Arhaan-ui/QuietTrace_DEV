scoreboard players set #route_cursor qt -4
execute if score #route_zsrc qt matches ..-1 run scoreboard players operation #route_cursor qt = #route_zsrc qt
execute if score #route_zsrc qt matches ..-1 run scoreboard players remove #route_cursor qt 4
scoreboard players operation #route_end qt = #route_zsrc qt
execute if score #route_zsrc qt matches ..-1 run scoreboard players set #route_end qt 4
execute if score #route_zsrc qt matches 0.. run scoreboard players add #route_end qt 4
