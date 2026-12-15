execute if score #build_step qt matches 32.. run function quiet_trace:install/finish
execute unless score #install_pending qt matches 1 run return 0
execute if score #build_delay qt matches 1.. run scoreboard players remove #build_delay qt 1
execute if score #build_delay qt matches 0 as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s run function quiet_trace:install/step
