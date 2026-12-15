# No brake. The straight catch road ends in dead rail and a solid bumper.
execute unless block ~21 ~-12 ~ minecraft:rail[shape=east_west] run return run function quiet_trace:encounter/line/fault
scoreboard players set #lz_route qt 2
title @a[gamemode=survival,distance=..34] actionbar {text:"Brake missed    Hold on",color:"red"}
function quiet_trace:encounter/line/release
