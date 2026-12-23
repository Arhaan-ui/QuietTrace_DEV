# The field-camp approach exits over its existing southern path stones at z+9.
# This is a physical route endpoint, not a progressive site or credit flag.
data modify storage quiet_trace:campaign plan.opening set value {port:{}}
execute store result storage quiet_trace:campaign plan.opening.x int 1 run data get entity @s Pos[0] 1
execute store result storage quiet_trace:campaign plan.opening.z int 1 run data get entity @s Pos[2] 1
data modify storage quiet_trace:campaign plan.opening.port.x set from storage quiet_trace:campaign plan.opening.x
execute store result score #cp_open_y qt run data get entity @s Pos[1] 1
scoreboard players add #cp_open_y qt 1
execute store result storage quiet_trace:campaign plan.opening.port.y int 1 run scoreboard players get #cp_open_y qt
execute store result score #cp_open_z qt run data get entity @s Pos[2] 1
scoreboard players add #cp_open_z qt 9
execute store result storage quiet_trace:campaign plan.opening.port.z int 1 run scoreboard players get #cp_open_z qt
