execute unless entity @s[type=minecraft:player] run return 0
execute unless data storage quiet_trace:geography cabin.x run return 0
execute at @s run function quiet_trace:story/arm/activate
