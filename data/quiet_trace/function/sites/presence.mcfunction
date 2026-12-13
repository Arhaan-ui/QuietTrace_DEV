# Proximity only permits local ambience and response checks. It never awards a site.
# The first approach to the surveyors cabin is the first guaranteed local anomaly.
# A door-like sound comes from the porch, followed by a faint chime from the side of the cabin.
execute if entity @s[tag=qt_cabin] if entity @a[gamemode=survival,distance=..30] run scoreboard players set #cabin_seen qt 1
execute if entity @s[tag=qt_cabin] if score #watch_intro qt matches -1 if entity @a[gamemode=survival,distance=..30] run scoreboard players set #watch_intro qt 40
# One randomized porch cue on first approach; never play the door and chime together.
scoreboard players set #cabin_newcue qt 0
execute if entity @s[tag=qt_cabin] if score #soundlock qt matches 0 if entity @a[gamemode=survival,distance=..16,tag=!qt_cabin_approach_heard] run scoreboard players set #cabin_newcue qt 1
execute if score #cabin_newcue qt matches 1 store result score #roll2 qt run random value 1..3
execute if score #cabin_newcue qt matches 1 if score #roll2 qt matches 1 positioned ~ ~1 ~6 run playsound minecraft:block.wooden_door.close block @a[gamemode=survival,distance=..16,tag=!qt_cabin_approach_heard] ~ ~ ~ 0.56 0.66
execute if score #cabin_newcue qt matches 1 if score #roll2 qt matches 2 positioned ~5 ~2 ~-1 run playsound minecraft:block.chain.hit block @a[gamemode=survival,distance=..16,tag=!qt_cabin_approach_heard] ~ ~ ~ 0.24 0.52
execute if score #cabin_newcue qt matches 1 if score #roll2 qt matches 3 positioned ~-4 ~1 ~3 run playsound minecraft:block.gravel.step block @a[gamemode=survival,distance=..16,tag=!qt_cabin_approach_heard] ~ ~ ~ 0.36 0.72
execute if score #cabin_newcue qt matches 1 run tag @a[gamemode=survival,distance=..16,tag=!qt_cabin_approach_heard] add qt_cabin_approach_heard
execute if score #cabin_newcue qt matches 1 run scoreboard players set #soundlock qt 8
execute unless score @s qt_cd matches 0.. run scoreboard players set @s qt_cd 0
execute if score @s qt_cd matches 1.. run scoreboard players remove @s qt_cd 1
execute if score @s qt_cd matches 0 if score #soundlock qt matches 0 run function quiet_trace:events/site_roll
# Optional event responses: players can close an anomalously opened door or relight the site candle.
execute if entity @s[tag=qt_event_candle] if entity @s[tag=qt_cabin] if block ~1 ~1 ~-1 minecraft:candle[lit=true] run function quiet_trace:events/site/candle_return
execute if entity @s[tag=qt_event_candle] if entity @s[tag=qt_pump] if block ~0 ~1 ~15 minecraft:candle[lit=true] run function quiet_trace:events/site/candle_return
execute if entity @s[tag=qt_event_door] if entity @s[tag=qt_cabin] if block ~ ~1 ~6 minecraft:spruce_door[open=false] run function quiet_trace:events/site/door_return
execute if entity @s[tag=qt_event_door] if entity @s[tag=qt_cairn] if block ~9 ~0 ~-4 minecraft:oak_door[open=false] run function quiet_trace:events/site/door_return
execute if entity @s[tag=qt_event_door] if entity @s[tag=qt_tower] if block ~9 ~0 ~-5 minecraft:oak_door[open=false] run function quiet_trace:events/site/door_return
execute if entity @s[tag=qt_event_door] if entity @s[tag=qt_quarry] if block ~8 ~1 ~-5 minecraft:oak_door[open=false] run function quiet_trace:events/site/door_return
execute if entity @s[tag=qt_event_door] if entity @s[tag=qt_archive] if block ~ ~1 ~5 minecraft:iron_door[open=false] run function quiet_trace:events/site/door_return
execute if entity @s[tag=qt_event_door] if entity @s[tag=qt_listening] if block ~ ~1 ~5 minecraft:iron_door[open=false] run function quiet_trace:events/site/door_return
execute if entity @s[tag=qt_event_door] if entity @s[tag=qt_settlement] if block ~-12 ~1 ~-3 minecraft:oak_door[open=false] run function quiet_trace:events/site/door_return
execute if entity @s[tag=qt_event_door] if entity @s[tag=qt_station] if block ~-5 ~1 ~-1 minecraft:dark_oak_door[open=false] run function quiet_trace:events/site/door_return
execute if entity @s[tag=qt_event_door] if entity @s[tag=qt_pump] if block ~ ~1 ~11 minecraft:oak_door[open=false] run function quiet_trace:events/site/door_return
