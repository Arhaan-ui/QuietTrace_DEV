execute if entity @e[type=minecraft:marker,tag=qt_site,distance=..3,limit=1] run scoreboard players set #cp_ready qt 0
execute if data storage quiet_trace:campaign build.site{mode:"underground"} positioned ~ ~-40 ~ if entity @e[type=minecraft:marker,tag=qt_site,distance=..3,limit=1] run scoreboard players set #cp_ready qt 0
