# Called at the candidate's surface with the player as executor.
execute unless entity @s[distance=16..32] run return 0
execute unless block ~ ~-1 ~ #quiet_trace:watcher_ground run return 0
execute unless block ~ ~ ~ #quiet_trace:watcher_passable run return 0
execute unless block ~ ~1 ~ #quiet_trace:watcher_passable run return 0
execute unless block ~ ~2 ~ #quiet_trace:watcher_passable run return 0
execute store result score #watch_py qt run data get entity @s Pos[1] 1
summon minecraft:marker ~ ~1.5 ~ {Tags:["qt_watcher_probe"]}
execute store result score #watch_dy qt run data get entity @e[type=minecraft:marker,tag=qt_watcher_probe,limit=1,sort=nearest] Pos[1] 1
scoreboard players operation #watch_dy qt -= #watch_py qt
scoreboard players set #watch_visible qt 0
scoreboard players set #watch_ray qt 0
execute if score #watch_dy qt matches -5..6 at @s anchored eyes positioned ^ ^ ^0.5 facing entity @e[type=minecraft:marker,tag=qt_watcher_probe,limit=1,sort=nearest] feet run function quiet_trace:events/watcher/ray
kill @e[type=minecraft:marker,tag=qt_watcher_probe,limit=1,sort=nearest]
execute unless score #watch_visible qt matches 1 run return 0
execute facing entity @s eyes rotated ~ 0 store success score #watchspawn qt run summon minecraft:armor_stand ~ ~ ~ {Tags:["qt_watcher","qt_watcher_new"],Invisible:1b,ShowArms:0b,NoBasePlate:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,Marker:1b,DisabledSlots:4144959}
# Summoned entities do not reliably inherit the command's facing.
execute if score #watchspawn qt matches 1 facing entity @s eyes rotated ~ 0 run tp @e[type=minecraft:armor_stand,tag=qt_watcher_new,distance=..2,limit=1,sort=nearest] ~ ~ ~ ~ ~
