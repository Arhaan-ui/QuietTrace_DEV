execute unless entity @s[type=minecraft:player] run return 0
execute unless dimension minecraft:overworld run return 0
tellraw @s {text:"Read-only inspection. Compare the original builder and your world before manually replacing any blocks.",color:"gray"}
tellraw @s {text:"Station marker: inspect ~0 ~1 ~2 (original bell). Cabin marker: inspect ~0 ~1 ~0 (original harp). Coordinates are relative to the site marker.",color:"gray"}
execute unless entity @e[type=minecraft:marker,tag=qt_station,distance=..40,limit=1] unless entity @e[type=minecraft:marker,tag=qt_cabin,distance=..40,limit=1] run tellraw @s {text:"No station or cabin marker within 40 blocks.",color:"red"}
