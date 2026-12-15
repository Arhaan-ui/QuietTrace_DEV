execute unless score #v15 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v15 qt 1
execute if score #visits qt matches 28.. run function quiet_trace:progress/check_ready
function quiet_trace:audio/request {cue:"minecraft:block.iron_door.open voice @a[gamemode=survival,distance=..34] ~ ~1 ~ 0.22 0.70",key:"12",targets:"@a[gamemode=survival,distance=..34]"}
