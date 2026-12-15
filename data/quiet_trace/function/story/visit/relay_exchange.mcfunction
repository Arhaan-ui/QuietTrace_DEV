execute unless score #v13 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v13 qt 1
execute if score #visits qt matches 28.. run function quiet_trace:progress/check_ready
function quiet_trace:audio/request {cue:"minecraft:block.amethyst_block.chime voice @a[gamemode=survival,distance=..32] ~ ~ ~ 0.20 0.58",key:"1",targets:"@a[gamemode=survival,distance=..32]"}
