# The Junction marker remains loaded during installation. Only remove water in
# the authored walking corridors, leaving controls and furnishings intact.
execute as @e[type=minecraft:marker,tag=qt_crossroads,limit=1] at @s run function quiet_trace:sites/crossroads/clear_return_water_at
