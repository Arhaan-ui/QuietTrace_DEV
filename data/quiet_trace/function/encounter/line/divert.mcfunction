# Remove the east leg first so neighbour updates see only a west-to-south bend.
execute unless block ~21 ~-12 ~ minecraft:rail run return run function quiet_trace:encounter/line/fault
execute unless block ~22 ~-12 ~ minecraft:rail run return run function quiet_trace:encounter/line/fault
execute unless block ~21 ~-12 ~1 minecraft:air run return run function quiet_trace:encounter/line/fault
execute unless block ~21 ~-12 ~2 minecraft:rail run return run function quiet_trace:encounter/line/fault
setblock ~22 ~-12 ~ minecraft:air
setblock ~21 ~-12 ~1 minecraft:rail[shape=north_south]
setblock ~21 ~-12 ~ minecraft:rail[shape=south_west]
execute unless block ~21 ~-12 ~ minecraft:rail[shape=south_west] run return run function quiet_trace:encounter/line/fault
scoreboard players set #lz_route qt 1
title @a[gamemode=survival,distance=..34] actionbar {text:"BRAKE SET    Service bay    Stay seated",color:"aqua"}
function quiet_trace:encounter/line/release
