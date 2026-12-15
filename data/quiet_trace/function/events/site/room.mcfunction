# A low room tone comes from below the structure, not from the player's feet.
execute if entity @s[tag=qt_archive] positioned ~ ~-10 ~ run function quiet_trace:audio/dispatch {cue:"minecraft:ambient.cave voice @a[gamemode=survival,distance=..30] ~ ~ ~ 0.30 0.72",key:"0",targets:"@a[gamemode=survival,distance=..30]"}
execute if entity @s[tag=qt_archive] positioned ~ ~-10 ~ run function quiet_trace:events/field/source_spawn
execute if entity @s[tag=qt_listening] positioned ~ ~-15 ~ run function quiet_trace:audio/dispatch {cue:"minecraft:ambient.cave voice @a[gamemode=survival,distance=..30] ~ ~ ~ 0.28 0.58",key:"0",targets:"@a[gamemode=survival,distance=..30]"}
execute if entity @s[tag=qt_listening] positioned ~ ~-15 ~ run function quiet_trace:events/field/source_spawn
execute unless entity @s[tag=qt_archive] unless entity @s[tag=qt_listening] run function quiet_trace:audio/dispatch {cue:"minecraft:ambient.cave voice @a[gamemode=survival,distance=..30] ~ ~-4 ~ 0.30 0.72",key:"0",targets:"@a[gamemode=survival,distance=..30]"}
execute unless entity @s[tag=qt_archive] unless entity @s[tag=qt_listening] positioned ~ ~-4 ~ run function quiet_trace:events/field/source_spawn
