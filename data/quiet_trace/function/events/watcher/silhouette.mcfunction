# Choose a visible, supported position ahead of the player. No sighting is consumed on failure.
scoreboard players set #watchspawn qt 0
execute store result score #watchpos qt run random value 1..3
execute if score #watchpos qt matches 1 rotated ~ 0 positioned ^ ^ ^22 positioned over motion_blocking_no_leaves run function quiet_trace:events/watcher/probe
execute if score #watchpos qt matches 2 rotated ~-18 0 positioned ^ ^ ^18 positioned over motion_blocking_no_leaves run function quiet_trace:events/watcher/probe
execute if score #watchpos qt matches 3 rotated ~18 0 positioned ^ ^ ^18 positioned over motion_blocking_no_leaves run function quiet_trace:events/watcher/probe
execute if score #watchspawn qt matches 0 rotated ~ 0 positioned ^ ^ ^22 positioned over motion_blocking_no_leaves run function quiet_trace:events/watcher/probe
execute if score #watchspawn qt matches 0 rotated ~-18 0 positioned ^ ^ ^18 positioned over motion_blocking_no_leaves run function quiet_trace:events/watcher/probe
execute if score #watchspawn qt matches 0 rotated ~18 0 positioned ^ ^ ^18 positioned over motion_blocking_no_leaves run function quiet_trace:events/watcher/probe
execute as @e[type=minecraft:armor_stand,tag=qt_watcher_new] at @s run function quiet_trace:events/watcher/model
execute as @e[type=minecraft:armor_stand,tag=qt_watcher_new] run scoreboard players set @s qt_watch 28
execute as @e[type=minecraft:armor_stand,tag=qt_watcher_new] at @s run function quiet_trace:audio/dispatch {cue:"minecraft:block.sculk_sensor.clicking voice @a[gamemode=survival,distance=..28] ~ ~1 ~ 0.20 0.46",key:"27",targets:"@a[gamemode=survival,distance=..28]"}
tag @e[type=minecraft:armor_stand,tag=qt_watcher_new] remove qt_watcher_new
