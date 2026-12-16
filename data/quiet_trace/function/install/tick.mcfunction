execute if score #cp_install qt matches 1 run return run function quiet_trace:install/native/tick
execute if score #build_step qt matches 32.. run function quiet_trace:install/finish
execute unless score #install_pending qt matches 1 run return 0
execute if score #foundation_pending qt matches 1 as @e[type=minecraft:marker,tag=qt_foundation_work,limit=1] at @s run return run function quiet_trace:install/foundation/tick
execute if score #foundation_pending qt matches 1 run return 0
execute if score #approach_pending qt matches 1 as @e[type=minecraft:marker,tag=qt_approach_work,limit=1] at @s run return run function quiet_trace:install/approach/tick
execute if score #approach_pending qt matches 1 run return 0
execute if score #route_pending qt matches 1 as @e[type=minecraft:marker,tag=qt_route_work,limit=1] at @s run return run function quiet_trace:install/route_stage/tick
execute if score #route_pending qt matches 1 run return 0
execute if score #terrain_wait qt matches 1.. run scoreboard players remove #terrain_wait qt 1
execute if score #terrain_search qt matches 10 as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s run return run function quiet_trace:install/terrain/search_10
execute if score #terrain_search qt matches 12 as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s run return run function quiet_trace:install/terrain/search_12
execute if score #terrain_search qt matches 13 as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s run return run function quiet_trace:install/terrain/search_13
execute if score #terrain_search qt matches 14 as @e[type=minecraft:marker,tag=qt_listening,limit=1] at @s run return run function quiet_trace:install/terrain/search_14
execute if score #terrain_search qt matches 15..22 as @e[type=minecraft:marker,tag=qt_route_origin,limit=1] at @s run return run function quiet_trace:install/terrain/underground_search
execute if score #terrain_search qt matches 15..22 unless entity @e[type=minecraft:marker,tag=qt_route_origin,limit=1] as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s run return run function quiet_trace:install/terrain/underground_search
execute if score #terrain_search qt matches 23 as @e[type=minecraft:marker,tag=qt_signal_lab,limit=1] at @s run return run function quiet_trace:install/terrain/search_late
execute if score #terrain_search qt matches 24 as @e[type=minecraft:marker,tag=qt_surveyor_infirmary,limit=1] at @s run return run function quiet_trace:install/terrain/search_late
execute if score #terrain_search qt matches 25 as @e[type=minecraft:marker,tag=qt_false_platform,limit=1] at @s run return run function quiet_trace:install/terrain/search_late
execute if score #terrain_search qt matches 26 as @e[type=minecraft:marker,tag=qt_flood_gauge_hall,limit=1] at @s run return run function quiet_trace:install/terrain/search_late
execute if score #terrain_search qt matches 27 as @e[type=minecraft:marker,tag=qt_fifth_ledger,limit=1] at @s run return run function quiet_trace:install/terrain/search_late
execute if score #terrain_search qt matches 28 as @e[type=minecraft:marker,tag=qt_surface_return,limit=1] at @s run return run function quiet_trace:install/terrain/search_late
execute if score #terrain_search qt matches 29 as @e[type=minecraft:marker,tag=qt_return_beacon,limit=1] at @s run return run function quiet_trace:install/terrain/search_late
execute if score #terrain_search qt matches 30 as @e[type=minecraft:marker,tag=qt_relay_hamlet,limit=1] at @s run return run function quiet_trace:install/terrain/search_late
execute if score #terrain_search qt matches 31 as @e[type=minecraft:marker,tag=qt_mirror_observatory,limit=1] at @s run return run function quiet_trace:install/terrain/search_late
execute if score #build_delay qt matches 1.. run scoreboard players remove #build_delay qt 1
execute if score #build_delay qt matches 0 as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s run function quiet_trace:install/step
