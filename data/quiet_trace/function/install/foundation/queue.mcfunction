# Keep the accepted candidate and its owned terrain tickets until the foundation is ready.
execute unless entity @e[type=minecraft:marker,tag=qt_foundation_work,distance=..2,limit=1] run summon minecraft:marker ~ ~ ~ {Tags:["qt_foundation_work"]}
scoreboard players operation #foundation_site qt = #terrain_search qt
scoreboard players set #foundation_step qt 0
scoreboard players set #foundation_ready qt 0
scoreboard players set #foundation_pending qt 1
