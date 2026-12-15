execute unless entity @s[type=minecraft:marker,tag=qt_route_work] run return 0
execute if score #route_wait qt matches 1.. run return run scoreboard players remove #route_wait qt 1
execute if score #route_mode qt matches 3 run return run function quiet_trace:install/route_stage/release
execute if score #route_mode qt matches 2 run return run function quiet_trace:install/route_stage/build
execute unless score #route_axis qt matches 3 run function quiet_trace:install/route_stage/step
execute unless score #route_axis qt matches 3 run function quiet_trace:install/route_stage/step
execute unless score #route_axis qt matches 3 run function quiet_trace:install/route_stage/step
execute unless score #route_axis qt matches 3 run function quiet_trace:install/route_stage/step
execute if score #route_failed qt matches 1 run return run scoreboard players set #route_mode qt 3
execute unless score #route_axis qt matches 3 run return 0
execute if score #route_mode qt matches 0 run return run function quiet_trace:install/route_stage/wait
execute if score #route_unloaded qt matches 0 run return run scoreboard players set #route_mode qt 2
scoreboard players add #route_checks qt 1
execute if score #route_checks qt matches 5.. run scoreboard players set #route_failed qt 1
execute if score #route_failed qt matches 1 run return run scoreboard players set #route_mode qt 3
function quiet_trace:install/route_stage/wait
