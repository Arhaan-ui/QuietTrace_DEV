# Infer an existing installation before permitting any fresh initialization.
function quiet_trace:progress/count
execute if score #actual_visits qt matches 1.. run scoreboard players set #install_started qt 1
execute unless score #install_started qt matches 0.. run scoreboard players set #install_started qt 0
execute if score #installed qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #install_pending qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #visits qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #ending qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_4 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_5 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_6 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_7 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_8 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_9 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_10 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_11 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_12 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_13 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_14 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_15 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_16 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_17 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_18 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_19 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_20 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_21 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_22 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_23 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_24 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_25 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_26 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_27 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_28 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_29 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_30 qt matches 1.. run scoreboard players set #install_started qt 1
execute if score #placed_31 qt matches 1.. run scoreboard players set #install_started qt 1
execute unless score #install_paused qt matches 0.. run scoreboard players set #install_paused qt 0
execute if score #installed qt matches 1 run function quiet_trace:install/check_ledger
execute if score #installed qt matches 1 if score #missing qt matches 1.. run scoreboard players set #install_paused qt 1
execute if score #installed qt matches 1 if score #missing qt matches 1.. run scoreboard players set #installed qt 0
function quiet_trace:progress/count
function quiet_trace:audio/load
execute if score #install_paused qt matches 1 run scoreboard players set #install_pending qt 0
execute if score #installed qt matches 1 if score #install_pending qt matches 1 run scoreboard players set #install_pending qt 0
execute if score #install_started qt matches 1 unless score #installed qt matches 1 unless score #install_pending qt matches 1 run scoreboard players set #install_paused qt 1
execute if score #install_pending qt matches 1 run function quiet_trace:install/check_step
