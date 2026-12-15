execute unless score #v5 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v5 qt 1
execute if score #visits qt matches 28.. run function quiet_trace:progress/check_ready
