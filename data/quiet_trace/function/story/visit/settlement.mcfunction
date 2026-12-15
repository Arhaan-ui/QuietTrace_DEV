execute unless score #v7 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v7 qt 1
function quiet_trace:audio/request {cue:"minecraft:block.wooden_door.open voice @a[gamemode=survival,distance=..34] ~ ~ ~ 0.22 0.68",key:"31",targets:"@a[gamemode=survival,distance=..34]"}
execute if score #visits qt matches 28.. run function quiet_trace:progress/check_ready
