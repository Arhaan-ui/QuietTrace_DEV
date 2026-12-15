scoreboard players add @s qt 1
execute if score @s qt matches 0 run function quiet_trace:encounter/pressure/ready
