# Only idle, empty, pack-issued vehicles. Keep the one nearest the site marker.
execute unless score #line_phase qt matches 0 run return 0
execute unless score #lz_occupied qt matches 0 run return 0
tag @e[type=minecraft:minecart,tag=qt_lz_trolley,distance=..34] remove qt_lz_keep
tag @e[type=minecraft:minecart,tag=qt_lz_trolley,sort=nearest,distance=..34,limit=1] add qt_lz_keep
execute unless entity @e[type=minecraft:minecart,tag=qt_lz_trolley,tag=qt_lz_keep,distance=..34] run return 0
kill @e[type=minecraft:minecart,tag=qt_lz_trolley,tag=!qt_lz_keep,distance=..34]
tag @e[type=minecraft:minecart,tag=qt_lz_trolley,tag=qt_lz_keep,distance=..34] remove qt_lz_keep
scoreboard players set #lz_count qt 0
execute as @e[type=minecraft:minecart,tag=qt_lz_trolley,distance=..34] run scoreboard players add #lz_count qt 1
