# Player command, at the player's position in the Overworld. Survey only.
execute unless entity @s[type=minecraft:player] run return 0
execute unless dimension minecraft:overworld run return 0
execute at @s summon minecraft:marker run function quiet_trace:geography/campaign/start
