execute unless score #cp_reason qt matches 0..5 run scoreboard players set #cp_reason qt 0
execute if score #cp_reason qt matches 0 run scoreboard players add #cp_fail0 qt 1
execute if score #cp_reason qt matches 1 run scoreboard players add #cp_fail1 qt 1
execute if score #cp_reason qt matches 2 run scoreboard players add #cp_fail2 qt 1
execute if score #cp_reason qt matches 3 run scoreboard players add #cp_fail3 qt 1
execute if score #cp_reason qt matches 4 run scoreboard players add #cp_fail4 qt 1
execute if score #cp_reason qt matches 5 run scoreboard players add #cp_fail5 qt 1
