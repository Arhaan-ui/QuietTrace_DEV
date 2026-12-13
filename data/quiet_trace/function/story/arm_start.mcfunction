execute unless entity @s[type=minecraft:player] run tellraw @a {text:"Run this command in-game as a player near your group.",color:"red"}
execute if entity @s[type=minecraft:player] unless entity @e[type=minecraft:marker,tag=qt_first_camp,limit=1] run tellraw @s {text:"The survey camp is not marked yet. Run the installation first.",color:"red"}
execute if entity @s[type=minecraft:player] if entity @e[type=minecraft:marker,tag=qt_first_camp,limit=1] run function quiet_trace:story/arm/activate
