# Three levers feed a live miniature board. Light follows the selected line.
execute if score #v16 qt matches 1.. run return 0
execute if block ~-4 ~3 ~5 minecraft:lever[powered=true] if block ~-4 ~2 ~3 minecraft:oxidized_copper_bulb[lit=false] run setblock ~-4 ~2 ~3 minecraft:oxidized_copper_bulb[lit=true]
execute if block ~-4 ~3 ~5 minecraft:lever[powered=false] if block ~-4 ~2 ~3 minecraft:oxidized_copper_bulb[lit=true] run setblock ~-4 ~2 ~3 minecraft:oxidized_copper_bulb[lit=false]
execute if block ~0 ~3 ~5 minecraft:lever[powered=true] if block ~0 ~2 ~3 minecraft:oxidized_copper_bulb[lit=false] run setblock ~0 ~2 ~3 minecraft:oxidized_copper_bulb[lit=true]
execute if block ~0 ~3 ~5 minecraft:lever[powered=false] if block ~0 ~2 ~3 minecraft:oxidized_copper_bulb[lit=true] run setblock ~0 ~2 ~3 minecraft:oxidized_copper_bulb[lit=false]
execute if block ~4 ~3 ~5 minecraft:lever[powered=true] if block ~4 ~2 ~3 minecraft:oxidized_copper_bulb[lit=false] run setblock ~4 ~2 ~3 minecraft:oxidized_copper_bulb[lit=true]
execute if block ~4 ~3 ~5 minecraft:lever[powered=false] if block ~4 ~2 ~3 minecraft:oxidized_copper_bulb[lit=true] run setblock ~4 ~2 ~3 minecraft:oxidized_copper_bulb[lit=false]
execute if block ~0 ~1 ~10 minecraft:stone_button[powered=true] unless entity @s[tag=qt_desk_down] unless block ~-4 ~2 ~3 minecraft:oxidized_copper_bulb[lit=true] run title @a[gamemode=survival,distance=..18] actionbar {text:"Check the west handle.",color:"gold"}
execute if block ~0 ~1 ~10 minecraft:stone_button[powered=true] unless entity @s[tag=qt_desk_down] if block ~0 ~3 ~5 minecraft:lever[powered=false] run title @a[gamemode=survival,distance=..18] actionbar {text:"Check the centre handle.",color:"gold"}
execute if block ~0 ~1 ~10 minecraft:stone_button[powered=true] unless entity @s[tag=qt_desk_down] if block ~4 ~3 ~5 minecraft:lever[powered=false] run title @a[gamemode=survival,distance=..18] actionbar {text:"Check the east handle.",color:"gold"}
execute if block ~0 ~1 ~10 minecraft:stone_button[powered=true] run tag @s add qt_desk_down
execute if entity @s[tag=qt_desk_down] unless block ~0 ~1 ~10 minecraft:stone_button[powered=true] run tag @s remove qt_desk_down
