# Invoke with {index:N} only after inspecting the confirmed structure and its route.
execute unless entity @s[type=minecraft:player] run return 0
execute unless dimension minecraft:overworld run return 0
execute unless score #install_paused qt matches 1 run return 0
execute unless score #route_reconcile_required qt matches 1 run return 0
$scoreboard players set #reviewed_route_idx qt $(index)
execute unless score #reviewed_route_idx qt matches 1..5 run tellraw @s {text:"The route index must be 1 through 5.",color:"red"}
execute unless score #reviewed_route_idx qt matches 1..5 run return 0
scoreboard players operation #prev_z_idx qt = #reviewed_route_idx qt
scoreboard players set #route_reconcile_required qt 0
tellraw @s {text:"Inspected route index recorded. Retry from the opening camp.",color:"gray"}
