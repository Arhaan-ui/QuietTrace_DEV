execute store result score #cw_y qt run data get entity @s Pos[1] 1
scoreboard players set #cw_bad qt 0
function quiet_trace:geography/campaign/walk/clearance
scoreboard players operation #cw_delta qt = #cw_y qt
scoreboard players operation #cw_delta qt -= #cw_prev qt
execute unless score #cw_delta qt matches -1..1 run scoreboard players set #cw_bad qt 1
scoreboard players set #cw_measured qt 1
kill @s
