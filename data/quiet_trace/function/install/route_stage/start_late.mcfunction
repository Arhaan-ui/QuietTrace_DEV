function quiet_trace:install/route_stage/start
scoreboard players operation #route_distance qt = #candidate_distance qt
scoreboard players set #route_late qt 1
scoreboard players set #route_zsrc qt 0
function quiet_trace:install/route_stage/rewind
