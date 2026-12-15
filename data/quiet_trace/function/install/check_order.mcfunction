# A missing predecessor cannot be repaired automatically after a later route was placed.
scoreboard players set #order_conflict qt 0
scoreboard players set #seen_placed qt 0
execute if score #seen_placed qt matches 1 unless score #placed_31 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_31 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_30 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_30 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_29 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_29 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_28 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_28 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_27 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_27 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_26 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_26 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_25 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_25 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_24 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_24 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_23 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_23 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_22 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_22 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_21 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_21 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_20 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_20 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_19 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_19 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_18 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_18 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_17 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_17 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_16 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_16 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_15 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_15 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_14 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_14 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_13 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_13 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_12 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_12 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_11 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_11 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_10 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_10 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_9 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_9 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_8 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_8 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_7 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_7 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_6 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_6 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_5 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_5 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #seen_placed qt matches 1 unless score #placed_4 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #placed_4 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #early_ledger qt matches 1 if score #seen_placed qt matches 1 unless score #placed_3 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #early_ledger qt matches 1 if score #placed_3 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #early_ledger qt matches 1 if score #seen_placed qt matches 1 unless score #placed_2 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #early_ledger qt matches 1 if score #placed_2 qt matches 1.. run scoreboard players set #seen_placed qt 1
execute if score #early_ledger qt matches 1 if score #seen_placed qt matches 1 unless score #placed_1 qt matches 1.. run scoreboard players set #order_conflict qt 1
execute if score #early_ledger qt matches 1 if score #placed_1 qt matches 1.. run scoreboard players set #seen_placed qt 1
