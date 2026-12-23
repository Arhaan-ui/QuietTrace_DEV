# Run at the actual no-leaves heightmap cell of the survey case.
# No terrain edits occur until all occupied and adjacent columns pass.
scoreboard players set #opening_fit qt 0
execute unless block ~ ~-1 ~ #quiet_trace:campaign_ground unless block ~ ~-1 ~ minecraft:dirt_path run return 0
kill @e[type=minecraft:marker,tag=qt_opening_probe]
summon minecraft:marker ~ ~ ~ {Tags:["qt_opening_probe"]}
execute store result score #opening_anchor_y qt run data get entity @e[type=minecraft:marker,tag=qt_opening_probe,limit=1] Pos[1] 1
scoreboard players set #opening_fit qt 1
function quiet_trace:sites/field_camp/check_footprint
kill @e[type=minecraft:marker,tag=qt_opening_probe]
