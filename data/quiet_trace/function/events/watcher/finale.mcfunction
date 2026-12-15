# The finale uses the same stationary model as ordinary sightings.
execute rotated 0 0 positioned ~0 ~-3 ~-11 run summon minecraft:armor_stand ~ ~ ~ {Tags:["qt_watcher","qt_final_watcher"],Invisible:1b,ShowArms:0b,NoBasePlate:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,Marker:1b,DisabledSlots:4144959}
execute as @e[type=minecraft:armor_stand,tag=qt_final_watcher] at @s run function quiet_trace:events/watcher/model
execute as @e[type=minecraft:armor_stand,tag=qt_final_watcher] run scoreboard players set @s qt_watch 5
