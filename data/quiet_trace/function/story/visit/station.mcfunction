execute unless score #v3 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v3 qt 1
function quiet_trace:audio/request {cue:"minecraft:block.note_block.bell voice @a[gamemode=survival,distance=..34] ~ ~ ~ 0.22 0.68",key:"18",targets:"@a[gamemode=survival,distance=..34]"}
execute if score #visits qt matches 28.. run function quiet_trace:progress/check_ready
