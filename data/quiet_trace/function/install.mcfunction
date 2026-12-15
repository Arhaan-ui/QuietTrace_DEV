execute unless entity @s[type=minecraft:player] run tellraw @a {text:"Run installation as an OP player in the Overworld.",color:"red"}
execute unless entity @s[type=minecraft:player] run return 0
execute unless dimension minecraft:overworld run tellraw @s {text:"Run installation in the Overworld.",color:"red"}
execute unless dimension minecraft:overworld run return 0
execute if score #install_started qt matches 1.. run tellraw @s {text:"Installation already started. Check quiet_trace:status or use quiet_trace:admin/retry_missing at the opening camp.",color:"gray"}
execute if score #install_started qt matches 1.. run return 0
execute if block ~ ~-1 ~ minecraft:water run tellraw @s {text:"Choose dry ground for the opening camp.",color:"red"}
execute if block ~ ~-1 ~ minecraft:water run return 0
function quiet_trace:install/begin
