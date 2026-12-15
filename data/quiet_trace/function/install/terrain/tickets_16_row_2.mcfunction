execute store success score #tr_t6 qt run forceload query ~-16 ~15
execute if score #tr_t6 qt matches 1 run scoreboard players set #tr_t6 qt 2
execute if score #tr_t6 qt matches 0 store success score #tr_t6 qt run forceload add ~-16 ~15
execute if score #tr_t6 qt matches 0 run scoreboard players set #terrain_ticket_failed qt 1
execute store success score #tr_t7 qt run forceload query ~0 ~15
execute if score #tr_t7 qt matches 1 run scoreboard players set #tr_t7 qt 2
execute if score #tr_t7 qt matches 0 store success score #tr_t7 qt run forceload add ~0 ~15
execute if score #tr_t7 qt matches 0 run scoreboard players set #terrain_ticket_failed qt 1
execute store success score #tr_t8 qt run forceload query ~15 ~15
execute if score #tr_t8 qt matches 1 run scoreboard players set #tr_t8 qt 2
execute if score #tr_t8 qt matches 0 store success score #tr_t8 qt run forceload add ~15 ~15
execute if score #tr_t8 qt matches 0 run scoreboard players set #terrain_ticket_failed qt 1
