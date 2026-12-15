execute store success score #tr_t0 qt run forceload query ~-48 ~-48
execute if score #tr_t0 qt matches 1 run scoreboard players set #tr_t0 qt 2
execute if score #tr_t0 qt matches 0 store success score #tr_t0 qt run forceload add ~-48 ~-48
execute if score #tr_t0 qt matches 0 run scoreboard players set #terrain_ticket_failed qt 1
execute store success score #tr_t1 qt run forceload query ~-32 ~-48
execute if score #tr_t1 qt matches 1 run scoreboard players set #tr_t1 qt 2
execute if score #tr_t1 qt matches 0 store success score #tr_t1 qt run forceload add ~-32 ~-48
execute if score #tr_t1 qt matches 0 run scoreboard players set #terrain_ticket_failed qt 1
execute store success score #tr_t2 qt run forceload query ~-16 ~-48
execute if score #tr_t2 qt matches 1 run scoreboard players set #tr_t2 qt 2
execute if score #tr_t2 qt matches 0 store success score #tr_t2 qt run forceload add ~-16 ~-48
execute if score #tr_t2 qt matches 0 run scoreboard players set #terrain_ticket_failed qt 1
execute store success score #tr_t3 qt run forceload query ~0 ~-48
execute if score #tr_t3 qt matches 1 run scoreboard players set #tr_t3 qt 2
execute if score #tr_t3 qt matches 0 store success score #tr_t3 qt run forceload add ~0 ~-48
execute if score #tr_t3 qt matches 0 run scoreboard players set #terrain_ticket_failed qt 1
execute store success score #tr_t4 qt run forceload query ~16 ~-48
execute if score #tr_t4 qt matches 1 run scoreboard players set #tr_t4 qt 2
execute if score #tr_t4 qt matches 0 store success score #tr_t4 qt run forceload add ~16 ~-48
execute if score #tr_t4 qt matches 0 run scoreboard players set #terrain_ticket_failed qt 1
execute store success score #tr_t5 qt run forceload query ~32 ~-48
execute if score #tr_t5 qt matches 1 run scoreboard players set #tr_t5 qt 2
execute if score #tr_t5 qt matches 0 store success score #tr_t5 qt run forceload add ~32 ~-48
execute if score #tr_t5 qt matches 0 run scoreboard players set #terrain_ticket_failed qt 1
execute store success score #tr_t6 qt run forceload query ~47 ~-48
execute if score #tr_t6 qt matches 1 run scoreboard players set #tr_t6 qt 2
execute if score #tr_t6 qt matches 0 store success score #tr_t6 qt run forceload add ~47 ~-48
execute if score #tr_t6 qt matches 0 run scoreboard players set #terrain_ticket_failed qt 1
