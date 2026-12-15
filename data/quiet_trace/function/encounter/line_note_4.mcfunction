scoreboard players set #railstep qt 4
scoreboard players set #line_idle qt 0
function quiet_trace:audio/play {cue:"minecraft:block.note_block.harp voice @a[gamemode=survival,distance=..32] ~ ~1 ~ 0.42 1.3348",key:"20",targets:"@a[gamemode=survival,distance=..32]"}
scoreboard players set #line_phase qt 2
scoreboard players set #line_timer qt 0
tag @s add qt_line_held
data merge entity @s {Motion:[0.0d,0.0d,0.0d]}
