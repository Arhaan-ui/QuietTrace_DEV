# Half-block steps stop at the first opaque block.
execute if entity @e[type=minecraft:marker,tag=qt_watcher_probe,distance=..0.75,limit=1] run return run scoreboard players set #watch_visible qt 1
execute unless block ~ ~ ~ #quiet_trace:watcher_passable run return 0
scoreboard players add #watch_ray qt 1
execute if score #watch_ray qt matches 72.. run return 0
execute positioned ^ ^ ^0.5 run function quiet_trace:events/watcher/ray
