scoreboard players set #terminus_north qt 1
execute store result score #story_audio_roll qt run random value 1..3
execute if score #story_audio_roll qt matches 1 run playsound minecraft:block.note_block.hat block @a[gamemode=survival,distance=..24] ~ ~2 ~ 0.10 0.79
execute if score #story_audio_roll qt matches 2 run playsound minecraft:block.chain.hit block @a[gamemode=survival,distance=..24] ~ ~2 ~ 0.09 0.48
execute if score #story_audio_roll qt matches 3 run playsound minecraft:block.lectern.book_page_turn block @a[gamemode=survival,distance=..24] ~ ~2 ~ 0.12 0.70
scoreboard players set #soundlock qt 3
