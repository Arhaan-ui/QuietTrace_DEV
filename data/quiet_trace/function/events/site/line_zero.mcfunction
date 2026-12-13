execute store result score #site_audio_roll qt run random value 1..3
execute if score #site_audio_roll qt matches 1 run playsound minecraft:entity.minecart.riding neutral @a[gamemode=survival,distance=..32] ~ ~1 ~ 0.14 0.52
execute if score #site_audio_roll qt matches 2 run playsound minecraft:block.chain.hit block @a[gamemode=survival,distance=..32] ~2 ~1 ~-3 0.18 0.48
execute if score #site_audio_roll qt matches 3 run playsound minecraft:block.note_block.harp block @a[gamemode=survival,distance=..32] ~-2 ~2 ~3 0.13 0.62
scoreboard players set #soundlock qt 8
execute positioned ~ ~1 ~ run function quiet_trace:events/field/source_spawn
