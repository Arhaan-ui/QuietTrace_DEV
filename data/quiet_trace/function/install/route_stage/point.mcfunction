execute store result storage quiet_trace:route point.x int 1 run scoreboard players get #route_px qt
execute store result storage quiet_trace:route point.z int 1 run scoreboard players get #route_pz qt
execute if score #route_mode qt matches 0 run function quiet_trace:install/route_stage/ticket_add with storage quiet_trace:route point
execute if score #route_mode qt matches 1 run function quiet_trace:install/route_stage/ticket_verify with storage quiet_trace:route point
