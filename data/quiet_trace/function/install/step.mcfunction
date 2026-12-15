execute unless score #install_pending qt matches 1 run return 0
# Staged route construction. First camp and survey case are built immediately in install/begin.
scoreboard players add #build_step qt 1
scoreboard players set #build_delay qt 20
execute if score #build_step qt matches 1 run function quiet_trace:install/site/1
execute if score #build_step qt matches 2 run function quiet_trace:install/site/2
execute if score #build_step qt matches 3 run function quiet_trace:install/site/3
execute if score #build_step qt matches 4 run function quiet_trace:install/site/4
execute if score #build_step qt matches 5 run function quiet_trace:install/site/5
execute if score #build_step qt matches 6 run function quiet_trace:install/site/6
execute if score #build_step qt matches 7 run function quiet_trace:install/site/7
execute if score #build_step qt matches 8 run function quiet_trace:install/site/8
execute if score #build_step qt matches 9 run function quiet_trace:install/site/9
execute if score #build_step qt matches 10 run scoreboard players set #terrain_search qt 10
execute if score #build_step qt matches 10 run scoreboard players set #terrain_index qt 0
execute if score #build_step qt matches 11 run function quiet_trace:install/site/11
execute if score #build_step qt matches 12 run scoreboard players set #terrain_search qt 12
execute if score #build_step qt matches 12 run scoreboard players set #terrain_index qt 0
execute if score #build_step qt matches 13 run scoreboard players set #terrain_search qt 13
execute if score #build_step qt matches 13 run scoreboard players set #terrain_index qt 0
execute if score #build_step qt matches 14 run scoreboard players set #terrain_search qt 14
execute if score #build_step qt matches 14 run scoreboard players set #terrain_index qt 0
execute if score #build_step qt matches 15 run function quiet_trace:install/terrain/start_15
execute if score #build_step qt matches 15 run function quiet_trace:install/terrain/start_15
execute if score #build_step qt matches 16 run function quiet_trace:install/terrain/start_16
execute if score #build_step qt matches 16 run function quiet_trace:install/terrain/start_16
execute if score #build_step qt matches 17 run function quiet_trace:install/terrain/start_17
execute if score #build_step qt matches 17 run function quiet_trace:install/terrain/start_17
execute if score #build_step qt matches 18 run function quiet_trace:install/terrain/start_18
execute if score #build_step qt matches 18 run function quiet_trace:install/terrain/start_18
execute if score #build_step qt matches 19 run function quiet_trace:install/terrain/start_19
execute if score #build_step qt matches 19 run function quiet_trace:install/terrain/start_19
execute if score #build_step qt matches 20 run function quiet_trace:install/terrain/start_20
execute if score #build_step qt matches 20 run function quiet_trace:install/terrain/start_20
execute if score #build_step qt matches 21 run function quiet_trace:install/terrain/start_21
execute if score #build_step qt matches 21 run function quiet_trace:install/terrain/start_21
execute if score #build_step qt matches 22 run function quiet_trace:install/terrain/start_22
execute if score #build_step qt matches 22 run function quiet_trace:install/terrain/start_22
execute if score #build_step qt matches 23 as @e[type=minecraft:marker,tag=qt_signal_lab,limit=1] at @s run function quiet_trace:install/site/23
execute if score #build_step qt matches 24 as @e[type=minecraft:marker,tag=qt_surveyor_infirmary,limit=1] at @s run function quiet_trace:install/site/24
execute if score #build_step qt matches 25 as @e[type=minecraft:marker,tag=qt_false_platform,limit=1] at @s run function quiet_trace:install/site/25
execute if score #build_step qt matches 26 as @e[type=minecraft:marker,tag=qt_flood_gauge_hall,limit=1] at @s run function quiet_trace:install/site/26
execute if score #build_step qt matches 27 as @e[type=minecraft:marker,tag=qt_fifth_ledger,limit=1] at @s run function quiet_trace:install/site/27




execute if score #build_step qt matches 28 as @e[type=minecraft:marker,tag=qt_surface_return,limit=1] at @s run function quiet_trace:install/site/28
execute if score #build_step qt matches 29 as @e[type=minecraft:marker,tag=qt_return_beacon,limit=1] at @s run function quiet_trace:install/site/29
execute if score #build_step qt matches 30 as @e[type=minecraft:marker,tag=qt_relay_hamlet,limit=1] at @s run function quiet_trace:install/site/30
execute if score #build_step qt matches 31 as @e[type=minecraft:marker,tag=qt_mirror_observatory,limit=1] at @s run function quiet_trace:install/site/31
execute if score #build_step qt matches 32 run function quiet_trace:install/finish
execute if score #terrain_search qt matches 10..31 run return 0
function quiet_trace:install/check_step
