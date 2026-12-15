data merge entity @s {Motion:[0.0d,0.0d,0.0d]}
execute if block ~-5 ~-1 ~ minecraft:redstone_block run setblock ~-5 ~-1 ~ minecraft:polished_blackstone
tellraw @a[gamemode=survival,distance=..32] {text:"The felt buffers held. No record taken. Dismount and follow the yellow walk west. Call the trolley and try the red brake at the stop.",color:"gold"}
function quiet_trace:encounter/line/reset
