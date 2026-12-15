execute unless entity @s[tag=qt_relay_trace] run return 0
execute unless loaded ~-9 ~1 ~-8 run return 0
execute unless loaded ~9 ~1 ~8 run return 0
execute if score @s qt matches 1 run setblock ~-9 ~1 ~-8 minecraft:oxidized_copper_bulb[lit=true,powered=false]
execute if score @s qt matches 13 run setblock ~9 ~1 ~-8 minecraft:oxidized_copper_bulb[lit=true,powered=false]
execute if score @s qt matches 25 run setblock ~-9 ~1 ~8 minecraft:oxidized_copper_bulb[lit=true,powered=false]
execute if score @s qt matches 37 run setblock ~9 ~1 ~8 minecraft:oxidized_copper_bulb[lit=true,powered=false]
execute if score @s qt matches 75 run particle minecraft:electric_spark ~ ~1 ~5 0.2 0.1 0.2 0.01 12 force @a[distance=..30]
execute if score @s qt matches 75 run tellraw @a[gamemode=survival,distance=..32] {text:"Four lamps above. A mark under the key, where the wire ends. The east gate is open.",color:"gray"}
scoreboard players add @s qt 1
execute if score @s qt matches 76.. run tag @s remove qt_relay_trace
