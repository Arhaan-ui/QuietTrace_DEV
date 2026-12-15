execute on passengers if entity @s[type=minecraft:player] run tellraw @s {text:"Line Zero was interrupted. Return the cart to the west detector to retry.",color:"gray"}
execute on passengers if entity @s[type=minecraft:player] on vehicle run data merge entity @s {Motion:[0.2d,0.0d,0.0d]}
tag @s remove qt_line_held
tag @s remove qt_line_cart
