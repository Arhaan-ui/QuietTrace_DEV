scoreboard players set #route_px qt -404
execute if score #route_side qt matches 1 run scoreboard players set #route_px qt -396
scoreboard players operation #route_pz qt = #route_cursor qt
function quiet_trace:install/route_stage/point
function quiet_trace:install/route_stage/advance
