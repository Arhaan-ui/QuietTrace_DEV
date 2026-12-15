execute unless entity @s[type=minecraft:player] run return 0
execute unless dimension minecraft:overworld run return 0
execute unless score #install_paused qt matches 1 run return 0
execute unless entity @e[type=minecraft:marker,tag=qt_origin,distance=..32,limit=1] run return 0
execute unless entity @e[type=minecraft:marker,tag=qt_field_camp,distance=..32,limit=1] run tellraw @s {text:"Opening markers are incomplete. Inspect the camp before repairing them.",color:"red"}
execute unless entity @e[type=minecraft:marker,tag=qt_field_camp,distance=..32,limit=1] run return 0
scoreboard players set #opening_ready qt 1
execute if score #opening_ready qt matches 1 run tellraw @s {text:"Opening placement confirmed. Retry missing stages from the camp.",color:"gray"}
