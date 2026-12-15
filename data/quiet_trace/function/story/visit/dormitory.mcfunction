execute unless score #v12 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v12 qt 1
execute if score #visits qt matches 28.. run function quiet_trace:progress/check_ready
function quiet_trace:audio/request {cue:"minecraft:block.note_block.bell voice @a[gamemode=survival,distance=..32] ~ ~1 ~ 0.18 0.70",key:"18",targets:"@a[gamemode=survival,distance=..32]"}
