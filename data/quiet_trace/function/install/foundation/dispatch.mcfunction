# One bounded foundation operation per tick.
execute if score #foundation_step qt matches 0 run scoreboard players operation #qt_caisson_depth qt = #qt_pile_0 qt
execute if score #foundation_step qt matches 0 positioned ~-32 ~ ~-32 run function quiet_trace:install/foundation/caisson_pile
execute if score #foundation_step qt matches 1 run scoreboard players operation #qt_caisson_depth qt = #qt_pile_1 qt
execute if score #foundation_step qt matches 1 positioned ~-32 ~ ~0 run function quiet_trace:install/foundation/caisson_pile
execute if score #foundation_step qt matches 2 run scoreboard players operation #qt_caisson_depth qt = #qt_pile_2 qt
execute if score #foundation_step qt matches 2 positioned ~-32 ~ ~32 run function quiet_trace:install/foundation/caisson_pile
execute if score #foundation_step qt matches 3 run scoreboard players operation #qt_caisson_depth qt = #qt_pile_3 qt
execute if score #foundation_step qt matches 3 positioned ~-16 ~ ~-32 run function quiet_trace:install/foundation/caisson_pile
execute if score #foundation_step qt matches 4 run scoreboard players operation #qt_caisson_depth qt = #qt_pile_4 qt
execute if score #foundation_step qt matches 4 positioned ~-16 ~ ~0 run function quiet_trace:install/foundation/caisson_pile
execute if score #foundation_step qt matches 5 run scoreboard players operation #qt_caisson_depth qt = #qt_pile_5 qt
execute if score #foundation_step qt matches 5 positioned ~-16 ~ ~32 run function quiet_trace:install/foundation/caisson_pile
execute if score #foundation_step qt matches 6 run scoreboard players operation #qt_caisson_depth qt = #qt_pile_6 qt
execute if score #foundation_step qt matches 6 positioned ~0 ~ ~-32 run function quiet_trace:install/foundation/caisson_pile
execute if score #foundation_step qt matches 7 run scoreboard players operation #qt_caisson_depth qt = #qt_pile_7 qt
execute if score #foundation_step qt matches 7 positioned ~0 ~ ~0 run function quiet_trace:install/foundation/caisson_pile
execute if score #foundation_step qt matches 8 run scoreboard players operation #qt_caisson_depth qt = #qt_pile_8 qt
execute if score #foundation_step qt matches 8 positioned ~0 ~ ~32 run function quiet_trace:install/foundation/caisson_pile
execute if score #foundation_step qt matches 9 run scoreboard players operation #qt_caisson_depth qt = #qt_pile_9 qt
execute if score #foundation_step qt matches 9 positioned ~16 ~ ~-32 run function quiet_trace:install/foundation/caisson_pile
execute if score #foundation_step qt matches 10 run scoreboard players operation #qt_caisson_depth qt = #qt_pile_10 qt
execute if score #foundation_step qt matches 10 positioned ~16 ~ ~0 run function quiet_trace:install/foundation/caisson_pile
execute if score #foundation_step qt matches 11 run scoreboard players operation #qt_caisson_depth qt = #qt_pile_11 qt
execute if score #foundation_step qt matches 11 positioned ~16 ~ ~32 run function quiet_trace:install/foundation/caisson_pile
execute if score #foundation_step qt matches 12 run scoreboard players operation #qt_caisson_depth qt = #qt_pile_12 qt
execute if score #foundation_step qt matches 12 positioned ~32 ~ ~-32 run function quiet_trace:install/foundation/caisson_pile
execute if score #foundation_step qt matches 13 run scoreboard players operation #qt_caisson_depth qt = #qt_pile_13 qt
execute if score #foundation_step qt matches 13 positioned ~32 ~ ~0 run function quiet_trace:install/foundation/caisson_pile
execute if score #foundation_step qt matches 14 run scoreboard players operation #qt_caisson_depth qt = #qt_pile_14 qt
execute if score #foundation_step qt matches 14 positioned ~32 ~ ~32 run function quiet_trace:install/foundation/caisson_pile
execute if score #foundation_step qt matches 15 run fill ~-36 ~-52 ~-36 ~-1 ~-48 ~36 minecraft:deepslate_bricks replace minecraft:water
execute if score #foundation_step qt matches 16 run fill ~0 ~-52 ~-36 ~36 ~-48 ~36 minecraft:deepslate_bricks replace minecraft:water
execute if score #foundation_step qt matches 17 run fill ~-36 ~-52 ~-36 ~-1 ~-48 ~36 minecraft:deepslate_bricks replace minecraft:air
execute if score #foundation_step qt matches 18 run fill ~0 ~-52 ~-36 ~36 ~-48 ~36 minecraft:deepslate_bricks replace minecraft:air
execute if score #foundation_step qt matches 19 run fill ~-36 ~-52 ~-36 ~-1 ~-48 ~36 minecraft:deepslate_bricks replace minecraft:cave_air
execute if score #foundation_step qt matches 20 run fill ~0 ~-52 ~-36 ~36 ~-48 ~36 minecraft:deepslate_bricks replace minecraft:cave_air
execute if score #foundation_step qt matches 21 run fill ~-36 ~-47 ~-36 ~-1 ~-44 ~36 minecraft:deepslate_bricks replace minecraft:water
execute if score #foundation_step qt matches 22 run fill ~0 ~-47 ~-36 ~36 ~-44 ~36 minecraft:deepslate_bricks replace minecraft:water
execute if score #foundation_step qt matches 23 run fill ~-36 ~-47 ~-36 ~-1 ~-44 ~36 minecraft:deepslate_bricks replace minecraft:air
execute if score #foundation_step qt matches 24 run fill ~0 ~-47 ~-36 ~36 ~-44 ~36 minecraft:deepslate_bricks replace minecraft:air
execute if score #foundation_step qt matches 25 run fill ~-36 ~-47 ~-36 ~-1 ~-44 ~36 minecraft:deepslate_bricks replace minecraft:cave_air
execute if score #foundation_step qt matches 26 run fill ~0 ~-47 ~-36 ~36 ~-44 ~36 minecraft:deepslate_bricks replace minecraft:cave_air
execute if score #foundation_step qt matches 27 run fill ~-36 ~-43 ~-36 ~-1 ~-38 ~36 minecraft:deepslate_bricks replace minecraft:water
execute if score #foundation_step qt matches 28 run fill ~0 ~-43 ~-36 ~36 ~-38 ~36 minecraft:deepslate_bricks replace minecraft:water
execute if score #foundation_step qt matches 29 run fill ~-36 ~-43 ~-36 ~-1 ~-38 ~36 minecraft:deepslate_bricks replace minecraft:air
execute if score #foundation_step qt matches 30 run fill ~0 ~-43 ~-36 ~36 ~-38 ~36 minecraft:deepslate_bricks replace minecraft:air
execute if score #foundation_step qt matches 31 run fill ~-36 ~-43 ~-36 ~-1 ~-38 ~36 minecraft:deepslate_bricks replace minecraft:cave_air
execute if score #foundation_step qt matches 32 run fill ~0 ~-43 ~-36 ~36 ~-38 ~36 minecraft:deepslate_bricks replace minecraft:cave_air
execute if score #foundation_step qt matches 33 run fill ~-36 ~-37 ~-36 ~-1 ~-32 ~36 minecraft:deepslate_bricks replace minecraft:water
execute if score #foundation_step qt matches 34 run fill ~0 ~-37 ~-36 ~36 ~-32 ~36 minecraft:deepslate_bricks replace minecraft:water
execute if score #foundation_step qt matches 35 run fill ~-36 ~-37 ~-36 ~-1 ~-32 ~36 minecraft:deepslate_bricks replace minecraft:air
execute if score #foundation_step qt matches 36 run fill ~0 ~-37 ~-36 ~36 ~-32 ~36 minecraft:deepslate_bricks replace minecraft:air
execute if score #foundation_step qt matches 37 run fill ~-36 ~-37 ~-36 ~-1 ~-32 ~36 minecraft:deepslate_bricks replace minecraft:cave_air
execute if score #foundation_step qt matches 38 run fill ~0 ~-37 ~-36 ~36 ~-32 ~36 minecraft:deepslate_bricks replace minecraft:cave_air
execute if score #foundation_step qt matches 39 run fill ~-36 ~-31 ~-36 ~-1 ~-26 ~36 minecraft:deepslate_bricks replace minecraft:water
execute if score #foundation_step qt matches 40 run fill ~0 ~-31 ~-36 ~36 ~-26 ~36 minecraft:deepslate_bricks replace minecraft:water
execute if score #foundation_step qt matches 41 run fill ~-36 ~-31 ~-36 ~-1 ~-26 ~36 minecraft:deepslate_bricks replace minecraft:air
execute if score #foundation_step qt matches 42 run fill ~0 ~-31 ~-36 ~36 ~-26 ~36 minecraft:deepslate_bricks replace minecraft:air
execute if score #foundation_step qt matches 43 run fill ~-36 ~-31 ~-36 ~-1 ~-26 ~36 minecraft:deepslate_bricks replace minecraft:cave_air
execute if score #foundation_step qt matches 44 run fill ~0 ~-31 ~-36 ~36 ~-26 ~36 minecraft:deepslate_bricks replace minecraft:cave_air
execute if score #foundation_step qt matches 45 run fill ~-36 ~-25 ~-36 ~-1 ~-20 ~36 minecraft:deepslate_bricks replace minecraft:water
execute if score #foundation_step qt matches 46 run fill ~0 ~-25 ~-36 ~36 ~-20 ~36 minecraft:deepslate_bricks replace minecraft:water
execute if score #foundation_step qt matches 47 run fill ~-36 ~-25 ~-36 ~-1 ~-20 ~36 minecraft:deepslate_bricks replace minecraft:air
execute if score #foundation_step qt matches 48 run fill ~0 ~-25 ~-36 ~36 ~-20 ~36 minecraft:deepslate_bricks replace minecraft:air
execute if score #foundation_step qt matches 49 run fill ~-36 ~-25 ~-36 ~-1 ~-20 ~36 minecraft:deepslate_bricks replace minecraft:cave_air
execute if score #foundation_step qt matches 50 run fill ~0 ~-25 ~-36 ~36 ~-20 ~36 minecraft:deepslate_bricks replace minecraft:cave_air
execute if score #foundation_step qt matches 51 run fill ~-36 ~-19 ~-36 ~-1 ~-16 ~36 minecraft:deepslate_bricks replace minecraft:water
execute if score #foundation_step qt matches 52 run fill ~0 ~-19 ~-36 ~36 ~-16 ~36 minecraft:deepslate_bricks replace minecraft:water
execute if score #foundation_step qt matches 53 run fill ~-36 ~-19 ~-36 ~-1 ~-16 ~36 minecraft:deepslate_bricks replace minecraft:air
execute if score #foundation_step qt matches 54 run fill ~0 ~-19 ~-36 ~36 ~-16 ~36 minecraft:deepslate_bricks replace minecraft:air
execute if score #foundation_step qt matches 55 run fill ~-36 ~-19 ~-36 ~-1 ~-16 ~36 minecraft:deepslate_bricks replace minecraft:cave_air
execute if score #foundation_step qt matches 56 run fill ~0 ~-19 ~-36 ~36 ~-16 ~36 minecraft:deepslate_bricks replace minecraft:cave_air
execute if score #foundation_step qt matches 57 run fill ~-5 ~-40 ~-46 ~5 ~-1 ~-27 minecraft:deepslate_bricks replace minecraft:water
execute if score #foundation_step qt matches 58 run fill ~-5 ~-40 ~-46 ~5 ~-1 ~-27 minecraft:deepslate_bricks replace minecraft:air
execute if score #foundation_step qt matches 59 run fill ~-5 ~-40 ~-46 ~5 ~-1 ~-27 minecraft:deepslate_bricks replace minecraft:cave_air
execute if score #foundation_step qt matches 60 run fill ~-5 ~-1 ~-46 ~5 ~-1 ~-27 minecraft:stone_bricks
