# Do not take over a cart reserved by the active Line Zero session.
execute if entity @s[tag=qt_line_cart] run return 0
execute if entity @s[tag=qt_false_cart] if score @s qt_echo matches 1 run return 0
tag @s remove qt_car_cart
tag @s remove qt_false_cart
tag @s add qt_false_cart
scoreboard players set @s qt_echo 1
execute if score #false_step qt matches 0 run scoreboard players set #false_step qt 1
