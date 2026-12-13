# Repair all existing survey cairns in place. Safe to run repeatedly.
execute as @e[type=minecraft:marker,tag=qt_trail_1] at @s run function quiet_trace:sites/trail/upgrade_one
execute as @e[type=minecraft:marker,tag=qt_trail_2] at @s run function quiet_trace:sites/trail/upgrade_two
execute as @e[type=minecraft:marker,tag=qt_trail_3] at @s run function quiet_trace:sites/trail/upgrade_three
tellraw @s {text:"Survey cairn beacons repaired. Look for the visible beacon beams.",color:"green"}
