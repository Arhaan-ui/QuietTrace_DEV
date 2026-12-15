# Mirror the live pair until the reading is filed. Lamps sit on the near bank.
execute if score #v6 qt matches 1.. run return 0
execute if block ~-5 ~2 ~-7 minecraft:lever[powered=true] if block ~-5 ~3 ~-6 minecraft:oxidized_copper_bulb[lit=false] run setblock ~-5 ~3 ~-6 minecraft:oxidized_copper_bulb[lit=true]
execute if block ~-5 ~2 ~-7 minecraft:lever[powered=false] if block ~-5 ~3 ~-6 minecraft:oxidized_copper_bulb[lit=true] run setblock ~-5 ~3 ~-6 minecraft:oxidized_copper_bulb[lit=false]
execute if block ~5 ~2 ~-7 minecraft:lever[powered=true] if block ~5 ~3 ~-6 minecraft:oxidized_copper_bulb[lit=false] run setblock ~5 ~3 ~-6 minecraft:oxidized_copper_bulb[lit=true]
execute if block ~5 ~2 ~-7 minecraft:lever[powered=false] if block ~5 ~3 ~-6 minecraft:oxidized_copper_bulb[lit=true] run setblock ~5 ~3 ~-6 minecraft:oxidized_copper_bulb[lit=false]
