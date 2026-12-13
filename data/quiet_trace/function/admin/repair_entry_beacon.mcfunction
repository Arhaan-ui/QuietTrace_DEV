# Run near the opening camp. The old cabin marker was stored 30 blocks below its surface entrance.
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~1280 ~ ~768 run forceload add ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~1280 ~ ~896 run forceload add ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~1280 ~ ~640 run forceload add ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~1280 ~ ~1024 run forceload add ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~1280 ~ ~512 run forceload add ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_cabin] at @s positioned ~ ~30 ~ run function quiet_trace:sites/underground/first_mast
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~1280 ~ ~768 run forceload remove ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~1280 ~ ~896 run forceload remove ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~1280 ~ ~640 run forceload remove ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~1280 ~ ~1024 run forceload remove ~-1 ~-1 ~1 ~1
execute as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s positioned ~1280 ~ ~512 run forceload remove ~-1 ~-1 ~1 ~1
tellraw @s {text:"First underground entrance beacon upgraded. Follow the tall copper-topped mast down to the cabin.",color:"gray"}
