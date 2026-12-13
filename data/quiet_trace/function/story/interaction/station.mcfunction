function quiet_trace:story/visit/station
particle minecraft:electric_spark ~ ~2 ~ 0.25 0.12 0.25 0.01 8 force @a[gamemode=survival,distance=..20]
tellraw @a[gamemode=survival,distance=..30] {text:"The station bell answers the passing cart. The tower's lamp is the next point on the line.",color:"gray"}
