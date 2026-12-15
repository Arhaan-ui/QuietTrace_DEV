# For older installations, run near the loaded cabin marker after checking the site.
execute unless entity @e[type=minecraft:marker,tag=qt_cabin,distance=..32,limit=1] run return 0
execute as @e[type=minecraft:marker,tag=qt_cabin,distance=..32,limit=1,sort=nearest] run function quiet_trace:geography/cabin/record
tellraw @s {text:"Cabin guidance position recorded.",color:"gray"}
