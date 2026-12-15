scoreboard players set #foundation_ready qt 1
execute if score #foundation_site qt matches 15 run function quiet_trace:install/place/15
execute if score #foundation_site qt matches 16 run function quiet_trace:install/place/16
execute if score #foundation_site qt matches 17 run function quiet_trace:install/place/17
execute if score #foundation_site qt matches 18 run function quiet_trace:install/place/18
execute if score #foundation_site qt matches 19 run function quiet_trace:install/place/19
execute if score #foundation_site qt matches 20 run function quiet_trace:install/place/20
execute if score #foundation_site qt matches 21 run function quiet_trace:install/place/21
execute if score #foundation_site qt matches 22 run function quiet_trace:install/place/22
execute if score #foundation_site qt matches 23 run function quiet_trace:install/place/23
execute if score #foundation_site qt matches 24 run function quiet_trace:install/place/24
execute if score #foundation_site qt matches 25 run function quiet_trace:install/place/25
execute if score #foundation_site qt matches 26 run function quiet_trace:install/place/26
execute if score #foundation_site qt matches 27 run function quiet_trace:install/place/27
function quiet_trace:install/terrain/tickets_64_remove
execute if score #foundation_site qt matches 15 if score #placed_15 qt matches 1.. run forceload add ~ ~
execute if score #foundation_site qt matches 16 if score #placed_16 qt matches 1.. run forceload add ~ ~
execute if score #foundation_site qt matches 17 if score #placed_17 qt matches 1.. run forceload add ~ ~
execute if score #foundation_site qt matches 18 if score #placed_18 qt matches 1.. run forceload add ~ ~
execute if score #foundation_site qt matches 19 if score #placed_19 qt matches 1.. run forceload add ~ ~
execute if score #foundation_site qt matches 20 if score #placed_20 qt matches 1.. run forceload add ~ ~
execute if score #foundation_site qt matches 21 if score #placed_21 qt matches 1.. run forceload add ~ ~
execute if score #foundation_site qt matches 22 if score #placed_22 qt matches 1.. run forceload add ~ ~
execute if score #foundation_site qt matches 23 if score #placed_23 qt matches 1.. run forceload add ~ ~
execute if score #foundation_site qt matches 24 if score #placed_24 qt matches 1.. run forceload add ~ ~
execute if score #foundation_site qt matches 25 if score #placed_25 qt matches 1.. run forceload add ~ ~
execute if score #foundation_site qt matches 26 if score #placed_26 qt matches 1.. run forceload add ~ ~
execute if score #foundation_site qt matches 27 if score #placed_27 qt matches 1.. run forceload add ~ ~
scoreboard players set #foundation_pending qt 0
scoreboard players set #foundation_ready qt 0
scoreboard players set #terrain_phase qt 0
scoreboard players set #terrain_search qt 0
function quiet_trace:install/check_step
kill @s
