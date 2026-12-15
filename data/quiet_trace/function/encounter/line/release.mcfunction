execute unless block ~18 ~-13 ~ minecraft:polished_blackstone run return run function quiet_trace:encounter/line/fault
setblock ~18 ~-13 ~ minecraft:redstone_block
data merge entity @s {Motion:[0.25d,0.0d,0.0d]}
scoreboard players set #line_timer qt 0
function quiet_trace:audio/play {cue:"minecraft:block.piston.contract voice @a[gamemode=survival,distance=..34] ~21 ~-12 ~ 0.38 0.78",key:"23",targets:"@a[gamemode=survival,distance=..34]"}
