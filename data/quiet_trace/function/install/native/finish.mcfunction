execute unless score #cp_install qt matches 1 run return 0
execute unless data storage quiet_trace:campaign network{status:"complete"} run return 0
scoreboard players set #missing qt 0
execute unless score #opening_ready qt matches 1 run scoreboard players add #missing qt 1
execute unless score #placed_4 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_5 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_6 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_7 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_8 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_9 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_10 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_11 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_12 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_13 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_14 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_15 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_16 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_17 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_18 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_19 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_20 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_21 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_22 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_23 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_24 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_25 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_26 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_27 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_28 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_29 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_30 qt matches 1.. run scoreboard players add #missing qt 1
execute unless score #placed_31 qt matches 1.. run scoreboard players add #missing qt 1
execute if score #missing qt matches 1.. run return run function quiet_trace:install/native/pause
scoreboard players set #installed qt 1
scoreboard players set #install_pending qt 0
scoreboard players set #install_paused qt 0
scoreboard players set #cp_install qt 0
scoreboard players set #install_started qt 1
tag @a[tag=qt_installer] remove qt_installer
tellraw @a {text:"The 28 sites and their surveyed exploration trail network are installed. Check /function quiet_trace:status for the campaign state.",color:"green"}
