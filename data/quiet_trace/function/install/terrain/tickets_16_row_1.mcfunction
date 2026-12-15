execute store success score #tr_t3 qt run forceload query ~-16 ~0
execute if score #tr_t3 qt matches 1 run scoreboard players set #tr_t3 qt 2
execute if score #tr_t3 qt matches 0 store success score #tr_t3 qt run forceload add ~-16 ~0
execute if score #tr_t3 qt matches 0 run scoreboard players set #terrain_ticket_failed qt 1
execute store success score #tr_t4 qt run forceload query ~0 ~0
execute if score #tr_t4 qt matches 1 run scoreboard players set #tr_t4 qt 2
execute if score #tr_t4 qt matches 0 store success score #tr_t4 qt run forceload add ~0 ~0
execute if score #tr_t4 qt matches 0 run scoreboard players set #terrain_ticket_failed qt 1
execute store success score #tr_t5 qt run forceload query ~15 ~0
execute if score #tr_t5 qt matches 1 run scoreboard players set #tr_t5 qt 2
execute if score #tr_t5 qt matches 0 store success score #tr_t5 qt run forceload add ~15 ~0
execute if score #tr_t5 qt matches 0 run scoreboard players set #terrain_ticket_failed qt 1
