execute store success score #tr_t0 qt run forceload query ~-16 ~-16
execute if score #tr_t0 qt matches 1 run scoreboard players set #tr_t0 qt 2
execute if score #tr_t0 qt matches 0 store success score #tr_t0 qt run forceload add ~-16 ~-16
execute if score #tr_t0 qt matches 0 run scoreboard players set #terrain_ticket_failed qt 1
execute store success score #tr_t1 qt run forceload query ~0 ~-16
execute if score #tr_t1 qt matches 1 run scoreboard players set #tr_t1 qt 2
execute if score #tr_t1 qt matches 0 store success score #tr_t1 qt run forceload add ~0 ~-16
execute if score #tr_t1 qt matches 0 run scoreboard players set #terrain_ticket_failed qt 1
execute store success score #tr_t2 qt run forceload query ~15 ~-16
execute if score #tr_t2 qt matches 1 run scoreboard players set #tr_t2 qt 2
execute if score #tr_t2 qt matches 0 store success score #tr_t2 qt run forceload add ~15 ~-16
execute if score #tr_t2 qt matches 0 run scoreboard players set #terrain_ticket_failed qt 1
