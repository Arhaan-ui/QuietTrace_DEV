# Keep the first four outdoor steps beyond each surface route port walkable.
scoreboard players operation #cp_delta qt = #cp_h qt
scoreboard players operation #cp_delta qt -= #cp_route_prev qt
execute unless score #cp_delta qt matches -1..1 run scoreboard players set #cp_reason qt 6
execute if score #cp_reason qt matches 6 run scoreboard players set #cp_bad qt 1
scoreboard players operation #cp_route_prev qt = #cp_h qt
scoreboard players set #cw_survey qt 1
scoreboard players set #cw_allow_bridge qt 1
scoreboard players set #cw_cell qt 0
scoreboard players set #cw_bad qt 0
function quiet_trace:geography/campaign/walk/cell
scoreboard players set #cw_bridge qt 0
scoreboard players set #cw_allow_bridge qt 0
scoreboard players set #cw_survey qt 0
execute if score #cw_cell qt matches 0 if score #cp_reason qt matches 0 run scoreboard players set #cp_reason qt 7
execute if score #cp_reason qt matches 6..7 run scoreboard players set #cp_bad qt 1
