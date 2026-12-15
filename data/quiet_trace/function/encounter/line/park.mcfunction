# As the trolley at the shoe. Discard momentum before measuring the resting position.
data merge entity @s {Motion:[0.0d,0.0d,0.0d]}
scoreboard players set #line_phase qt 2
scoreboard players set #line_timer qt 0
data modify storage quiet_trace:line rest set from entity @s Pos
title @a[gamemode=survival,distance=..22] actionbar {text:"RED BRAKE   North of the cart   Wait for the return signal",color:"gold"}
function quiet_trace:audio/play {cue:"minecraft:block.chain.hit voice @a[gamemode=survival,distance=..22] ~ ~1 ~-2 0.46 0.64",key:"5",targets:"@a[gamemode=survival,distance=..22]"}
