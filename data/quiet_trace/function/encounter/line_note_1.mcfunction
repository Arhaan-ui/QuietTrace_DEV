execute unless score #audio_owner qt matches 0 run return 0
execute unless score #audio_busy qt matches 0 run return 0
execute unless score #line_phase qt matches 4 run return 0
scoreboard players set #audio_owner qt 1
function quiet_trace:audio/stop_owned
scoreboard players set #line_phase qt 1
scoreboard players set #line_lease qt 0
scoreboard players set #line_absent qt 0
scoreboard players set #line_timer qt 0
scoreboard players set #railstep qt 1
scoreboard players set #line_idle qt 0
function quiet_trace:audio/play {cue:"minecraft:block.note_block.harp voice @a[gamemode=survival,distance=..32] ~ ~1 ~ 0.42 0.6674",key:"20",targets:"@a[gamemode=survival,distance=..32]"}
tag @s remove qt_line_held
data merge entity @s {Motion:[0.2d,0.0d,0.0d]}
