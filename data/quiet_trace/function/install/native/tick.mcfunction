execute if score #cp_state qt matches 4 if score #cn_state qt matches 0 if score #cp_auto qt matches 0 run scoreboard players set #cp_auto qt 1
execute if score #cp_state qt matches 4 if score #cn_state qt matches 0 if score #cp_build_stage qt matches ..0 run scoreboard players set #cp_build_stage qt 4
execute if score #cp_state qt matches 4 if score #cn_state qt matches 0 if score #cp_auto qt matches 1 run function quiet_trace:geography/campaign/build/next
execute if score #cp_state qt matches 0 run function quiet_trace:install/native/pause
execute if score #cp_state qt matches 5 run function quiet_trace:install/native/pause
execute if score #cp_state qt matches 6 run function quiet_trace:install/native/pause
execute if score #cp_state qt matches 14 run function quiet_trace:install/native/pause
execute if score #cn_state qt matches 2 run function quiet_trace:install/native/pause
