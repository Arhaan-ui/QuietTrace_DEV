# A real site door disturbance. Wooden doors can be closed by hand and receive a return response.
execute if entity @s[tag=qt_cabin] if block ~ ~1 ~6 minecraft:spruce_door run setblock ~ ~1 ~6 minecraft:spruce_door[facing=south,half=lower,hinge=left,open=true,powered=false]
execute if entity @s[tag=qt_cabin] if block ~ ~1 ~6 minecraft:spruce_door run setblock ~ ~2 ~6 minecraft:spruce_door[facing=south,half=upper,hinge=left,open=true,powered=false]
execute if entity @s[tag=qt_cairn] if block ~9 ~0 ~-4 minecraft:oak_door run setblock ~9 ~0 ~-4 minecraft:oak_door[facing=north,half=lower,hinge=right,open=true,powered=false]
execute if entity @s[tag=qt_cairn] if block ~9 ~0 ~-4 minecraft:oak_door run setblock ~9 ~1 ~-4 minecraft:oak_door[facing=north,half=upper,hinge=right,open=true,powered=false]
execute if entity @s[tag=qt_tower] if block ~9 ~0 ~-5 minecraft:oak_door run setblock ~9 ~0 ~-5 minecraft:oak_door[facing=north,half=lower,hinge=left,open=true,powered=false]
execute if entity @s[tag=qt_tower] if block ~9 ~0 ~-5 minecraft:oak_door run setblock ~9 ~1 ~-5 minecraft:oak_door[facing=north,half=upper,hinge=left,open=true,powered=false]
execute if entity @s[tag=qt_pump] if block ~ ~1 ~11 minecraft:oak_door run setblock ~ ~1 ~11 minecraft:oak_door[facing=north,half=lower,hinge=left,open=true,powered=false]
execute if entity @s[tag=qt_pump] if block ~ ~1 ~11 minecraft:oak_door run setblock ~ ~2 ~11 minecraft:oak_door[facing=north,half=upper,hinge=left,open=true,powered=false]
execute if entity @s[tag=qt_station] if block ~-5 ~1 ~-1 minecraft:dark_oak_door run setblock ~-5 ~1 ~-1 minecraft:dark_oak_door[facing=north,half=lower,hinge=left,open=true,powered=false]
execute if entity @s[tag=qt_station] if block ~-5 ~1 ~-1 minecraft:dark_oak_door run setblock ~-5 ~2 ~-1 minecraft:dark_oak_door[facing=north,half=upper,hinge=left,open=true,powered=false]
execute if entity @s[tag=qt_quarry] if block ~8 ~1 ~-5 minecraft:oak_door run setblock ~8 ~1 ~-5 minecraft:oak_door[facing=south,half=lower,hinge=left,open=true,powered=false]
execute if entity @s[tag=qt_quarry] if block ~8 ~1 ~-5 minecraft:oak_door run setblock ~8 ~2 ~-5 minecraft:oak_door[facing=south,half=upper,hinge=left,open=true,powered=false]
execute if entity @s[tag=qt_settlement] if block ~-12 ~1 ~-3 minecraft:oak_door run setblock ~-12 ~1 ~-3 minecraft:oak_door[facing=south,half=lower,hinge=left,open=true,powered=false]
execute if entity @s[tag=qt_settlement] if block ~-12 ~1 ~-3 minecraft:oak_door run setblock ~-12 ~2 ~-3 minecraft:oak_door[facing=south,half=upper,hinge=left,open=true,powered=false]

# The Archive and Listening Place use iron doors. Players cannot close those by hand,
# so those two locations get a localized latch echo to investigate instead of an impossible task.
execute if entity @s[tag=qt_archive] positioned ~ ~1 ~5 run function quiet_trace:audio/dispatch {cue:"minecraft:block.iron_trapdoor.close voice @a[gamemode=survival,distance=..30] ~ ~ ~ 0.18 0.58",key:"13",targets:"@a[gamemode=survival,distance=..30]"}
execute if entity @s[tag=qt_archive] positioned ~ ~1 ~5 run function quiet_trace:events/field/source_spawn
execute if entity @s[tag=qt_listening] positioned ~ ~ ~5 run function quiet_trace:audio/dispatch {cue:"minecraft:block.iron_trapdoor.close voice @a[gamemode=survival,distance=..30] ~ ~ ~ 0.18 0.58",key:"13",targets:"@a[gamemode=survival,distance=..30]"}
execute if entity @s[tag=qt_listening] positioned ~ ~ ~5 run function quiet_trace:events/field/source_spawn

# All other site doors in this event are wooden and can be closed manually.
execute unless entity @s[tag=qt_archive] unless entity @s[tag=qt_listening] run tag @s add qt_event_door
execute unless entity @s[tag=qt_archive] unless entity @s[tag=qt_listening] run function quiet_trace:audio/dispatch {cue:"minecraft:block.wooden_door.open voice @a[gamemode=survival,distance=..30] ~ ~ ~ 0.28 0.68",key:"31",targets:"@a[gamemode=survival,distance=..30]"}
execute unless entity @s[tag=qt_archive] unless entity @s[tag=qt_listening] positioned ~3 ~2 ~-3 run function quiet_trace:events/field/source_spawn
