execute as @e[type=minecraft:marker,tag=qt_site,limit=1] at @s run function quiet_trace:events/site/steps
tellraw @s {text:"Played a local site ambience test at the first site marker.",color:"gray"}
