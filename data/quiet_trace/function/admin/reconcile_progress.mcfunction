function quiet_trace:progress/count
scoreboard players operation #visits qt = #actual_visits qt
execute if score #actual_visits qt matches 28 run scoreboard players set #finalready qt 1
execute unless score #actual_visits qt matches 28 if score #ending qt matches 0 run scoreboard players set #finalready qt 0
function quiet_trace:progress/count
tellraw @s {text:"Record count reconciled from existing flags. Site flags and finale state were preserved.",color:"gray"}
