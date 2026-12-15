# A sealed station uses piles through local caves to a deeper bearing horizon.
# Reject sampled fluid or void at the pile toe and lava along the lower pile.
execute if block ~ ~-64 ~ minecraft:water run scoreboard players set #qt_pile_bad qt 1
execute if block ~ ~-64 ~ minecraft:lava run scoreboard players set #qt_pile_bad qt 1
execute if block ~ ~-64 ~ minecraft:air run scoreboard players set #qt_pile_bad qt 1
execute if block ~ ~-64 ~ minecraft:cave_air run scoreboard players set #qt_pile_bad qt 1
execute if block ~ ~-60 ~ minecraft:lava run scoreboard players set #qt_pile_bad qt 1
execute if block ~ ~-56 ~ minecraft:lava run scoreboard players set #qt_pile_bad qt 1
