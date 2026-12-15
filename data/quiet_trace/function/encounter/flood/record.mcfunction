execute if score #v22 qt matches 1.. run return 0
execute unless block ~18 ~1 ~0 minecraft:iron_bars unless block ~18 ~1 ~0 minecraft:rail unless block ~18 ~1 ~0 minecraft:air run return run tellraw @a[gamemode=survival,distance=..36] {text:"East track blocked. Clear the rail socket and press again.",color:"yellow"}
fill ~18 ~1 ~-2 ~18 ~3 ~2 minecraft:air replace minecraft:iron_bars
fill ~18 ~1 ~0 ~18 ~1 ~0 minecraft:rail[shape=east_west] replace minecraft:air
execute unless block ~18 ~1 ~0 minecraft:rail run return 0
function quiet_trace:story/visit/flood_gauge_hall
tellraw @a[gamemode=survival,distance=..36] {text:"East line open. The gauge reads zero. A fresh crest appears on the chart.",color:"gray"}
fill ~-9 ~8 ~17 ~-8 ~8 ~17 minecraft:red_terracotta replace minecraft:calcite
