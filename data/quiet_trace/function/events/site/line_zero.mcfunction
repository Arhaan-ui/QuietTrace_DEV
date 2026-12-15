execute store result score #site_audio_roll qt run random value 1..3
execute if score #site_audio_roll qt matches 1 run function quiet_trace:audio/dispatch {cue:"minecraft:entity.minecart.riding voice @a[gamemode=survival,distance=..32] ~ ~1 ~ 0.14 0.52",key:"32",targets:"@a[gamemode=survival,distance=..32]"}
execute if score #site_audio_roll qt matches 2 run function quiet_trace:audio/dispatch {cue:"minecraft:block.chain.hit voice @a[gamemode=survival,distance=..32] ~2 ~1 ~-3 0.18 0.48",key:"5",targets:"@a[gamemode=survival,distance=..32]"}
execute if score #site_audio_roll qt matches 3 run function quiet_trace:audio/dispatch {cue:"minecraft:block.note_block.harp voice @a[gamemode=survival,distance=..32] ~-2 ~2 ~3 0.13 0.62",key:"20",targets:"@a[gamemode=survival,distance=..32]"}
execute positioned ~ ~1 ~ run function quiet_trace:events/field/source_spawn
