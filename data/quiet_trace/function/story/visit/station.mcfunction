execute unless score #v3 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v3 qt 1
# The detector latch owns the bell, including the first crossing.
execute if score #visits qt matches 28.. run function quiet_trace:progress/check_ready
