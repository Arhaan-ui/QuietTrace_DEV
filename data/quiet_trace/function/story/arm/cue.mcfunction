# One spatialized sound for the whole group; choose a single source along the camp bearing.
scoreboard players set #roll qt 0
execute if score #visits qt matches ..9 store result score #roll qt run random value 1..5
execute if score #visits qt matches 10..18 store result score #roll qt run random value 1..6
execute if score #visits qt matches 19..28 store result score #roll qt run random value 1..7
execute if score #roll qt matches 1 facing entity @e[type=minecraft:marker,tag=qt_first_camp,limit=1] feet positioned ^ ^1 ^18 run function quiet_trace:audio/dispatch {cue:"minecraft:block.gravel.step voice @a[gamemode=survival,distance=..32] ~ ~ ~ 0.38 0.72",key:"11",targets:"@a[gamemode=survival,distance=..32]"}
execute if score #roll qt matches 2 facing entity @e[type=minecraft:marker,tag=qt_first_camp,limit=1] feet positioned ^ ^1 ^18 run function quiet_trace:audio/dispatch {cue:"minecraft:block.wooden_door.close voice @a[gamemode=survival,distance=..32] ~ ~ ~ 0.30 0.66",key:"30",targets:"@a[gamemode=survival,distance=..32]"}
execute if score #roll qt matches 3 facing entity @e[type=minecraft:marker,tag=qt_first_camp,limit=1] feet positioned ^ ^1 ^18 run function quiet_trace:audio/dispatch {cue:"minecraft:block.chain.hit voice @a[gamemode=survival,distance=..32] ~ ~ ~ 0.22 0.52",key:"5",targets:"@a[gamemode=survival,distance=..32]"}
execute if score #roll qt matches 4 facing entity @e[type=minecraft:marker,tag=qt_first_camp,limit=1] feet positioned ^ ^1 ^18 run function quiet_trace:audio/dispatch {cue:"minecraft:block.note_block.bell voice @a[gamemode=survival,distance=..32] ~ ~ ~ 0.16 0.62",key:"18",targets:"@a[gamemode=survival,distance=..32]"}
execute if score #roll qt matches 5 facing entity @e[type=minecraft:marker,tag=qt_first_camp,limit=1] feet positioned ^ ^1 ^18 run function quiet_trace:audio/dispatch {cue:"minecraft:block.amethyst_block.chime voice @a[gamemode=survival,distance=..32] ~ ~ ~ 0.14 0.50",key:"1",targets:"@a[gamemode=survival,distance=..32]"}
execute if score #roll qt matches 6 facing entity @e[type=minecraft:marker,tag=qt_first_camp,limit=1] feet positioned ^ ^1 ^18 run function quiet_trace:audio/dispatch {cue:"minecraft:block.sculk_sensor.clicking voice @a[gamemode=survival,distance=..32] ~ ~ ~ 0.12 0.58",key:"27",targets:"@a[gamemode=survival,distance=..32]"}
execute if score #roll qt matches 7 facing entity @e[type=minecraft:marker,tag=qt_first_camp,limit=1] feet positioned ^ ^1 ^18 run function quiet_trace:audio/dispatch {cue:"minecraft:block.note_block.bass voice @a[gamemode=survival,distance=..32] ~ ~ ~ 0.11 0.42",key:"17",targets:"@a[gamemode=survival,distance=..32]"}

# One randomized breadcrumb per cue, placed only on a dry supported heightmap surface.
execute store result score #crumbroll qt run random value 1..3
execute if score #crumbroll qt matches 1 facing entity @e[type=minecraft:marker,tag=qt_first_camp,limit=1] feet positioned ^1 ^ ^26 positioned over motion_blocking_no_leaves if block ~ ~ ~ air unless block ~ ~-1 ~ air unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ minecraft:lava run setblock ~ ~-1 ~ minecraft:mossy_cobblestone replace
execute if score #crumbroll qt matches 2 facing entity @e[type=minecraft:marker,tag=qt_first_camp,limit=1] feet positioned ^-2 ^ ^34 positioned over motion_blocking_no_leaves if block ~ ~ ~ air unless block ~ ~-1 ~ air unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ minecraft:lava run setblock ~ ~-1 ~ minecraft:mossy_cobblestone replace
execute if score #crumbroll qt matches 3 facing entity @e[type=minecraft:marker,tag=qt_first_camp,limit=1] feet positioned ^2 ^ ^42 positioned over motion_blocking_no_leaves if block ~ ~ ~ air unless block ~ ~-1 ~ air unless block ~ ~-1 ~ minecraft:water unless block ~ ~-1 ~ minecraft:lava run setblock ~ ~-1 ~ minecraft:mossy_cobblestone replace

# The closer the group gets to camp, the shorter the randomized silence between clues.
execute if entity @e[type=minecraft:marker,tag=qt_first_camp,distance=..64] store result score #guidecd qt run random value 22..44
execute if entity @e[type=minecraft:marker,tag=qt_first_camp,distance=65..128] store result score #guidecd qt run random value 36..64
execute if entity @e[type=minecraft:marker,tag=qt_first_camp,distance=129..256] store result score #guidecd qt run random value 52..88
execute unless entity @e[type=minecraft:marker,tag=qt_first_camp,distance=..256] store result score #guidecd qt run random value 65..110
