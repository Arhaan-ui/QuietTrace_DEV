execute rotated ~ 0 positioned ~ ~0.5625 ~ run summon minecraft:item_display ~ ~ ~ {Tags:["qt_watcher_part","qt_watcher_part_new"],item_display:"none",item:{id:"minecraft:paper",count:1,components:{"minecraft:item_model":"quiet_trace:watcher"}}}
data modify entity @e[type=minecraft:item_display,tag=qt_watcher_part_new,limit=1,sort=nearest] Rotation set from entity @s Rotation
tag @e[type=minecraft:item_display,tag=qt_watcher_part_new,limit=1,sort=nearest] remove qt_watcher_part_new
