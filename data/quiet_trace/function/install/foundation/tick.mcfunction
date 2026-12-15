execute unless entity @s[type=minecraft:marker,tag=qt_foundation_work] run return 0
execute if score #foundation_step qt matches 61.. run return run function quiet_trace:install/foundation/finish
function quiet_trace:install/foundation/dispatch
scoreboard players add #foundation_step qt 1
