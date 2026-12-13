# Repair visible guidance in a world where the earlier short cairns were already installed. Run near the origin camp.
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~320 ~ ~192 run forceload add ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~320 ~ ~320 run forceload add ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~320 ~ ~64 run forceload add ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~320 ~ ~448 run forceload add ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~320 ~ ~-64 run forceload add ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~640 ~ ~384 run forceload add ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~640 ~ ~512 run forceload add ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~640 ~ ~256 run forceload add ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~640 ~ ~640 run forceload add ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~640 ~ ~128 run forceload add ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~960 ~ ~576 run forceload add ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~960 ~ ~704 run forceload add ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~960 ~ ~448 run forceload add ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~960 ~ ~832 run forceload add ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~960 ~ ~320 run forceload add ~-1 ~-1 ~1 ~1
# ENSURE MISSING TRAIL MARKERS — use the original safe candidate positions, now with tall beacon cairns.
execute unless entity @e[type=minecraft:marker,tag=qt_trail_1,limit=1] as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~320 ~ ~192 positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ minecraft:lava run function quiet_trace:sites/trail/one
execute unless entity @e[type=minecraft:marker,tag=qt_trail_1,limit=1] as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~320 ~ ~320 positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ minecraft:lava run function quiet_trace:sites/trail/one
execute unless entity @e[type=minecraft:marker,tag=qt_trail_1,limit=1] as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~320 ~ ~64 positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ minecraft:lava run function quiet_trace:sites/trail/one
execute unless entity @e[type=minecraft:marker,tag=qt_trail_1,limit=1] as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~320 ~ ~448 positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ minecraft:lava run function quiet_trace:sites/trail/one
execute unless entity @e[type=minecraft:marker,tag=qt_trail_1,limit=1] as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~320 ~ ~-64 positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ minecraft:lava run function quiet_trace:sites/trail/one
execute unless entity @e[type=minecraft:marker,tag=qt_trail_2,limit=1] as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~640 ~ ~384 positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ minecraft:lava run function quiet_trace:sites/trail/two
execute unless entity @e[type=minecraft:marker,tag=qt_trail_2,limit=1] as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~640 ~ ~512 positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ minecraft:lava run function quiet_trace:sites/trail/two
execute unless entity @e[type=minecraft:marker,tag=qt_trail_2,limit=1] as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~640 ~ ~256 positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ minecraft:lava run function quiet_trace:sites/trail/two
execute unless entity @e[type=minecraft:marker,tag=qt_trail_2,limit=1] as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~640 ~ ~640 positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ minecraft:lava run function quiet_trace:sites/trail/two
execute unless entity @e[type=minecraft:marker,tag=qt_trail_2,limit=1] as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~640 ~ ~128 positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ minecraft:lava run function quiet_trace:sites/trail/two
execute unless entity @e[type=minecraft:marker,tag=qt_trail_3,limit=1] as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~960 ~ ~576 positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ minecraft:lava run function quiet_trace:sites/trail/three
execute unless entity @e[type=minecraft:marker,tag=qt_trail_3,limit=1] as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~960 ~ ~704 positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ minecraft:lava run function quiet_trace:sites/trail/three
execute unless entity @e[type=minecraft:marker,tag=qt_trail_3,limit=1] as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~960 ~ ~448 positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ minecraft:lava run function quiet_trace:sites/trail/three
execute unless entity @e[type=minecraft:marker,tag=qt_trail_3,limit=1] as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~960 ~ ~832 positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ minecraft:lava run function quiet_trace:sites/trail/three
execute unless entity @e[type=minecraft:marker,tag=qt_trail_3,limit=1] as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~960 ~ ~320 positioned over motion_blocking_no_leaves unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ minecraft:lava run function quiet_trace:sites/trail/three
execute as @e[type=minecraft:marker,tag=qt_trail_1] at @s run function quiet_trace:sites/trail/upgrade_one
execute as @e[type=minecraft:marker,tag=qt_trail_2] at @s run function quiet_trace:sites/trail/upgrade_two
execute as @e[type=minecraft:marker,tag=qt_trail_3] at @s run function quiet_trace:sites/trail/upgrade_three
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~320 ~ ~192 run forceload remove ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~320 ~ ~320 run forceload remove ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~320 ~ ~64 run forceload remove ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~320 ~ ~448 run forceload remove ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~320 ~ ~-64 run forceload remove ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~640 ~ ~384 run forceload remove ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~640 ~ ~512 run forceload remove ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~640 ~ ~256 run forceload remove ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~640 ~ ~640 run forceload remove ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~640 ~ ~128 run forceload remove ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~960 ~ ~576 run forceload remove ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~960 ~ ~704 run forceload remove ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~960 ~ ~448 run forceload remove ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~960 ~ ~832 run forceload remove ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~960 ~ ~320 run forceload remove ~-1 ~-1 ~1 ~1
tellraw @s {text:"Trail cairns upgraded. Follow the east-southeast line to the tall entry beacon.",color:"gray"}
