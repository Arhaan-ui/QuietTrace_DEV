execute unless score #terrain_phase qt matches 1 run scoreboard players set #terrain_row qt 0
execute unless score #terrain_phase qt matches 1 run scoreboard players set #terrain_ticket_failed qt 0
scoreboard players set #terrain_phase qt 1
function quiet_trace:install/terrain/late_load_row with storage quiet_trace:late
scoreboard players add #terrain_row qt 1
execute if score #terrain_row qt matches 9.. run scoreboard players set #terrain_phase qt 2
execute if score #terrain_phase qt matches 2 run scoreboard players set #terrain_wait qt 20
