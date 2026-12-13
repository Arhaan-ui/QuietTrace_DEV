# Quiet Trace installer — direct entry, no multi-step terrain gate.
execute unless entity @s[type=minecraft:player] run tellraw @a {text:"Run /function quiet_trace:install in-game as an OP player; console installation is disabled.",color:"red"}
execute if entity @s[type=minecraft:player] unless dimension minecraft:overworld run tellraw @s {text:"Run the installation in the Overworld.",color:"red"}
# Recover only an orphaned pending flag (no origin marker means the previous install never began).
execute if entity @s[type=minecraft:player] if dimension minecraft:overworld if score #install_pending qt matches 1 unless entity @e[type=minecraft:marker,tag=qt_origin,limit=1] run scoreboard players set #install_pending qt 0
# Existing-state feedback must run before starting a new install, because begin sets pending.
execute if entity @s[type=minecraft:player] if dimension minecraft:overworld if score #installed qt matches 1.. run tellraw @s {text:"The Vale Survey is already installed. Do not install it twice.",color:"red"}
execute if entity @s[type=minecraft:player] if dimension minecraft:overworld if score #install_pending qt matches 1.. run tellraw @s {text:"The Vale Survey is already preparing its sites. Give it a moment.",color:"dark_gray"}
execute if entity @s[type=minecraft:player] if dimension minecraft:overworld unless score #installed qt matches 1.. unless score #install_pending qt matches 1.. if block ~ ~-1 ~ minecraft:water run tellraw @s {text:"Choose dry ground for the opening camp. Forests and uneven terrain are allowed; water is not.",color:"red"}
execute if entity @s[type=minecraft:player] if dimension minecraft:overworld unless score #installed qt matches 1.. unless score #install_pending qt matches 1.. unless block ~ ~-1 ~ minecraft:water run function quiet_trace:install/begin
