# Keep the first four outdoor steps beyond each surface route port walkable.
scoreboard players operation #cp_delta qt = #cp_h qt
scoreboard players operation #cp_delta qt -= #cp_route_prev qt
execute unless score #cp_delta qt matches -1..1 run scoreboard players set #cp_reason qt 6
execute if score #cp_reason qt matches 6 run scoreboard players set #cp_bad qt 1
scoreboard players operation #cp_route_prev qt = #cp_h qt
