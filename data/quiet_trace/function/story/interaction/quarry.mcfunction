execute if entity @s[type=minecraft:minecart,tag=qt_lz_trolley] run return run function quiet_trace:encounter/line/record
function quiet_trace:story/visit/quarry
particle minecraft:electric_spark ~ ~-10 ~ 0.5 0.2 0.5 0.01 18 force @a[gamemode=survival,distance=..24]
tellraw @a[gamemode=survival,distance=..32] {text:"All four Line Zero plates have sounded. The empty stretch is deliberate; no fifth plate exists.",color:"gray"}
