# Stage the corridor before issuing block commands. The destination is the
# execution position at the station's underground floor.
scoreboard players set #route_late qt 0
execute unless entity @e[type=minecraft:marker,tag=qt_route_work,distance=..2,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["qt_route_work"]}
scoreboard players operation #route_prev_idx qt = #prev_z_idx qt
scoreboard players operation #route_dest_idx qt = #candidate_z_idx qt
scoreboard players operation #route_delta qt = #height_delta qt
scoreboard players set #route_zsrc qt 0
scoreboard players set #route_zdst qt 0
execute if score #route_prev_idx qt matches 2 run scoreboard players set #route_zsrc qt 128
execute if score #route_prev_idx qt matches 3 run scoreboard players set #route_zsrc qt -128
execute if score #route_prev_idx qt matches 4 run scoreboard players set #route_zsrc qt 256
execute if score #route_prev_idx qt matches 5 run scoreboard players set #route_zsrc qt -256
execute if score #route_dest_idx qt matches 2 run scoreboard players set #route_zdst qt 128
execute if score #route_dest_idx qt matches 3 run scoreboard players set #route_zdst qt -128
execute if score #route_dest_idx qt matches 4 run scoreboard players set #route_zdst qt 256
execute if score #route_dest_idx qt matches 5 run scoreboard players set #route_zdst qt -256
scoreboard players operation #route_zsrc qt -= #route_zdst qt
scoreboard players set #route_pending qt 1
scoreboard players set #route_failed qt 0
scoreboard players set #route_staged qt 0
scoreboard players set #route_mode qt 0
scoreboard players set #route_wait qt 0
scoreboard players set #route_checks qt 0
data modify storage quiet_trace:route tickets set value []
data modify storage quiet_trace:route point set value {x:0,z:0}
function quiet_trace:install/route_stage/rewind
