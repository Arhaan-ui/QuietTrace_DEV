scoreboard players add #ap_travel qt 8
scoreboard players add #ap_cursor qt 8
scoreboard players set #ap_phase qt 0
scoreboard players set #ap_len qt -40
scoreboard players operation #ap_len qt -= #ap_lane qt
execute if score #ap_leg qt matches 2 run scoreboard players operation #ap_len qt = #ap_x qt
execute if score #ap_leg qt matches 2 run scoreboard players operation #ap_len qt *= #ap_neg qt
execute if score #ap_leg qt matches 3 run scoreboard players operation #ap_len qt = #ap_z qt
execute if score #ap_leg qt matches 3 run scoreboard players operation #ap_len qt -= #ap_lane qt
execute if score #ap_cursor qt >= #ap_len qt run scoreboard players add #ap_leg qt 1
execute if score #ap_cursor qt >= #ap_len qt run scoreboard players set #ap_cursor qt 0
execute if score #ap_leg qt matches 4.. run function quiet_trace:install/approach/finish
