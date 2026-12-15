execute unless entity @s[type=minecraft:player] run return 0
execute unless dimension minecraft:overworld run return 0
execute unless score #install_paused qt matches 1 run return 0
scoreboard players set #confirmed qt 0
$scoreboard players set #confirm_stage qt $(stage)
# Invoke only after inspecting the entire structure and its route in game.
execute if score #confirm_stage qt matches 1 if score #conflict_1 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_trail_1,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 1 run scoreboard players set #placed_1 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 1 run scoreboard players set #conflict_1 qt 0
execute if score #confirm_stage qt matches 2 if score #conflict_2 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_trail_2,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 2 run scoreboard players set #placed_2 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 2 run scoreboard players set #conflict_2 qt 0
execute if score #confirm_stage qt matches 3 if score #conflict_3 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_trail_3,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 3 run scoreboard players set #placed_3 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 3 run scoreboard players set #conflict_3 qt 0
execute if score #confirm_stage qt matches 4 if score #conflict_4 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_cabin,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 4 run scoreboard players set #placed_4 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 4 run scoreboard players set #conflict_4 qt 0
execute if score #confirm_stage qt matches 5 if score #conflict_5 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_cairn,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 5 run scoreboard players set #placed_5 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 5 run scoreboard players set #conflict_5 qt 0
execute if score #confirm_stage qt matches 6 if score #conflict_6 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_station,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 6 run scoreboard players set #placed_6 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 6 run scoreboard players set #conflict_6 qt 0
execute if score #confirm_stage qt matches 7 if score #conflict_7 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_tower,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 7 run scoreboard players set #placed_7 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 7 run scoreboard players set #conflict_7 qt 0
execute if score #confirm_stage qt matches 8 if score #conflict_8 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_quarry,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 8 run scoreboard players set #placed_8 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 8 run scoreboard players set #conflict_8 qt 0
execute if score #confirm_stage qt matches 9 if score #conflict_9 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_pump,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 9 run scoreboard players set #placed_9 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 9 run scoreboard players set #conflict_9 qt 0
execute if score #confirm_stage qt matches 10 if score #conflict_10 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_settlement,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 10 run scoreboard players set #placed_10 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 10 run scoreboard players set #conflict_10 qt 0
execute if score #confirm_stage qt matches 11 if score #conflict_11 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_camp,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 11 run scoreboard players set #placed_11 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 11 run scoreboard players set #conflict_11 qt 0
execute if score #confirm_stage qt matches 12 if score #conflict_12 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_archive,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 12 run scoreboard players set #placed_12 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 12 run scoreboard players set #conflict_12 qt 0
execute if score #confirm_stage qt matches 13 if score #conflict_13 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_listening,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 13 run scoreboard players set #placed_13 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 13 run scoreboard players set #conflict_13 qt 0
execute if score #confirm_stage qt matches 14 if score #conflict_14 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_crossroads,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 14 run scoreboard players set #placed_14 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 14 run scoreboard players set #conflict_14 qt 0
execute if score #confirm_stage qt matches 15 if score #conflict_15 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_dormitory,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 15 run scoreboard players set #placed_15 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 15 run scoreboard players set #conflict_15 qt 0
execute if score #confirm_stage qt matches 16 if score #conflict_16 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_relay_exchange,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 16 run scoreboard players set #placed_16 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 16 run scoreboard players set #conflict_16 qt 0
execute if score #confirm_stage qt matches 17 if score #conflict_17 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_pressure_works,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 17 run scoreboard players set #placed_17 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 17 run scoreboard players set #conflict_17 qt 0
execute if score #confirm_stage qt matches 18 if score #conflict_18 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_copy_vault,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 18 run scoreboard players set #placed_18 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 18 run scoreboard players set #conflict_18 qt 0
execute if score #confirm_stage qt matches 19 if score #conflict_19 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_switchyard,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 19 run scoreboard players set #placed_19 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 19 run scoreboard players set #conflict_19 qt 0
execute if score #confirm_stage qt matches 20 if score #conflict_20 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_carriage_hall,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 20 run scoreboard players set #placed_20 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 20 run scoreboard players set #conflict_20 qt 0
execute if score #confirm_stage qt matches 21 if score #conflict_21 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_freight_lift,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 21 run scoreboard players set #placed_21 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 21 run scoreboard players set #conflict_21 qt 0
execute if score #confirm_stage qt matches 22 if score #conflict_22 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_signal_lab,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 22 run scoreboard players set #placed_22 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 22 run scoreboard players set #conflict_22 qt 0
execute if score #confirm_stage qt matches 23 if score #conflict_23 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_surveyor_infirmary,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 23 run scoreboard players set #placed_23 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 23 run scoreboard players set #conflict_23 qt 0
execute if score #confirm_stage qt matches 24 if score #conflict_24 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_false_platform,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 24 run scoreboard players set #placed_24 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 24 run scoreboard players set #conflict_24 qt 0
execute if score #confirm_stage qt matches 25 if score #conflict_25 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_flood_gauge_hall,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 25 run scoreboard players set #placed_25 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 25 run scoreboard players set #conflict_25 qt 0
execute if score #confirm_stage qt matches 26 if score #conflict_26 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_fifth_ledger,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 26 run scoreboard players set #placed_26 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 26 run scoreboard players set #conflict_26 qt 0
execute if score #confirm_stage qt matches 27 if score #conflict_27 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_last_underground_terminus,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 27 run scoreboard players set #placed_27 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 27 run scoreboard players set #conflict_27 qt 0
execute if score #confirm_stage qt matches 28 if score #conflict_28 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_return_beacon,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 28 run scoreboard players set #placed_28 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 28 run scoreboard players set #conflict_28 qt 0
execute if score #confirm_stage qt matches 29 if score #conflict_29 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_relay_hamlet,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 29 run scoreboard players set #placed_29 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 29 run scoreboard players set #conflict_29 qt 0
execute if score #confirm_stage qt matches 30 if score #conflict_30 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_mirror_observatory,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 30 run scoreboard players set #placed_30 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 30 run scoreboard players set #conflict_30 qt 0
execute if score #confirm_stage qt matches 31 if score #conflict_31 qt matches 1 if entity @e[type=minecraft:marker,tag=qt_last_survey_gate,distance=..32,limit=1] run scoreboard players set #confirmed qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 31 run scoreboard players set #placed_31 qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 31 run scoreboard players set #conflict_31 qt 0
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 14..22 run scoreboard players set #route_reconcile_required qt 1
execute if score #confirmed qt matches 1 if score #confirm_stage qt matches 14..22 run tellraw @s {text:"Confirm the inspected candidate route index using quiet_trace:admin/confirm_route_state before retrying.",color:"red"}
execute if score #confirmed qt matches 0 run tellraw @s {text:"No matching conflicted marker nearby. Stand at the inspected site and check the stage number.",color:"red"}
execute if score #confirmed qt matches 1 run tellraw @s {text:"Placement ledger confirmed. Return to the opening camp and run quiet_trace:admin/retry_missing.",color:"gray"}
