playsound minecraft:block.note_block.bass block @a[gamemode=survival,distance=..32] ~ ~-2 ~ 0.12 0.42
execute positioned ~ ~-2 ~ run function quiet_trace:events/field/source_spawn
