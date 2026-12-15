execute unless score #v19 qt matches 1.. run scoreboard players add #visits qt 1
scoreboard players set #v19 qt 1
execute if score #visits qt matches 28.. run function quiet_trace:progress/check_ready
function quiet_trace:audio/request {cue:"minecraft:block.amethyst_block.resonate voice @a[gamemode=survival,distance=..38] ~14 ~3 ~-8 0.16 0.48",key:"2",targets:"@a[gamemode=survival,distance=..38]"}
