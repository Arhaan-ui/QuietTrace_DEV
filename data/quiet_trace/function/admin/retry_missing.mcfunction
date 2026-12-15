execute unless entity @s[type=minecraft:player] run return 0
execute unless dimension minecraft:overworld run return 0
execute unless score #install_paused qt matches 1 run tellraw @s {text:"No paused installation to retry.",color:"gray"}
execute unless score #install_paused qt matches 1 run return 0
execute if score #route_failed qt matches 1 unless entity @e[type=minecraft:marker,tag=qt_route_work,limit=1] run tellraw @s {text:"Route work marker is unavailable. Inspect the placed station before retrying.",color:"red"}
execute if score #route_failed qt matches 1 unless entity @e[type=minecraft:marker,tag=qt_route_work,limit=1] run return 0
execute if score #route_failed qt matches 1 as @e[type=minecraft:marker,tag=qt_route_work,limit=1] at @s run return run function quiet_trace:install/route_stage/retry
execute unless entity @e[type=minecraft:marker,tag=qt_origin,limit=1] run tellraw @s {text:"Return to the opening camp to load its origin marker.",color:"red"}
execute unless entity @e[type=minecraft:marker,tag=qt_origin,limit=1] run return 0
tag @s add qt_installer
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s run function quiet_trace:admin/retry_missing_at_origin
tellraw @s {text:"Recovery pass finished. Check quiet_trace:status for remaining omissions.",color:"gray"}
