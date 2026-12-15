scoreboard players set #cabin_audio_latch qt 1
execute if block ~0 ~1 ~0 minecraft:note_block run return 0
function quiet_trace:audio/request {cue:"minecraft:block.note_block.harp voice @a[gamemode=survival,distance=..30] ~ ~1 ~ 0.35 0.6674",key:"20",targets:"@a[gamemode=survival,distance=..30]"}
