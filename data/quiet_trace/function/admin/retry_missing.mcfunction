# Run in the Overworld as OP, preferably near the opening camp so its origin marker is loaded.
execute unless entity @s[type=minecraft:player] run tellraw @a {text:"Run this recovery as an in-game OP player.",color:"red"}
execute unless entity @e[type=minecraft:marker,tag=qt_origin,limit=1] run tellraw @s {text:"Return to the opening camp so its origin marker is loaded, then retry.",color:"red"}
execute if entity @e[type=minecraft:marker,tag=qt_origin,limit=1] run tag @s add qt_installer
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s run function quiet_trace:admin/retry_missing_at_origin
tellraw @s {text:"Recovery pass finished. Check /function quiet_trace:status for remaining omissions.",color:"gray"}
