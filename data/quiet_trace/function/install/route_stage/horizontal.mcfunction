scoreboard players operation #route_px qt = #route_cursor qt
scoreboard players set #route_pz qt 0
execute if score #route_axis qt matches 0 run scoreboard players operation #route_pz qt = #route_zsrc qt
execute if score #route_side qt matches 0 run scoreboard players remove #route_pz qt 4
execute if score #route_side qt matches 1 run scoreboard players add #route_pz qt 4
function quiet_trace:install/route_stage/point
function quiet_trace:install/route_stage/advance
