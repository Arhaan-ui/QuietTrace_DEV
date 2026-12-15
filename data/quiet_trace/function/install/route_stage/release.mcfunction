execute if data storage quiet_trace:route tickets[0] run return run function quiet_trace:install/route_stage/ticket_remove with storage quiet_trace:route tickets[0]
scoreboard players set #route_pending qt 0
scoreboard players set #route_staged qt 0
execute if score #route_failed qt matches 1 run scoreboard players set #install_paused qt 1
execute if score #route_failed qt matches 1 run scoreboard players set #install_pending qt 0
execute if score #route_failed qt matches 1 run tellraw @a[tag=qt_installer] {text:"Route loading failed. Inspect the installation and retry from camp.",color:"red"}
execute unless score #route_failed qt matches 1 run kill @s
