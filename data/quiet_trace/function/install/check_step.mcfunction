# Pause immediately on an unplaced stage so later routes cannot use a stale predecessor.
execute unless score #install_pending qt matches 1 run return 0
execute if score #build_step qt matches 1 if score #early_ledger qt matches 1 unless score #placed_1 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 2 if score #early_ledger qt matches 1 unless score #placed_2 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 3 if score #early_ledger qt matches 1 unless score #placed_3 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 4 unless score #placed_4 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 5 unless score #placed_5 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 6 unless score #nc_state qt matches 1..2 unless score #placed_6 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 7 unless score #placed_7 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 8 unless score #placed_8 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 9 unless score #placed_9 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 10 unless score #placed_10 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 11 unless score #placed_11 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 12 unless score #placed_12 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 13 unless score #placed_13 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 14 unless score #placed_14 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 15 unless score #placed_15 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 16 unless score #placed_16 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 17 unless score #placed_17 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 18 unless score #placed_18 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 19 unless score #placed_19 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 20 unless score #placed_20 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 21 unless score #placed_21 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 22 unless score #placed_22 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 23 unless score #placed_23 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 24 unless score #placed_24 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 25 unless score #placed_25 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 26 unless score #placed_26 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 27 unless score #placed_27 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 28 unless score #placed_28 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 29 unless score #placed_29 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 30 unless score #placed_30 qt matches 1.. run function quiet_trace:install/pause
execute if score #build_step qt matches 31 unless score #placed_31 qt matches 1.. run function quiet_trace:install/pause
