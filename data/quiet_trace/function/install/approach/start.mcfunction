# Crossroads floor is the origin. The walking approach meets the north surface mouth.
execute if entity @e[type=minecraft:marker,tag=qt_approach_work,distance=..2,limit=1] run return 0
execute unless entity @e[type=minecraft:marker,tag=qt_listening,limit=1] run return run function quiet_trace:install/approach/fail
summon minecraft:marker ~ ~ ~ {Tags:["qt_approach_work"]}
execute store result score #ap_cx qt run data get entity @s Pos[0] 1
execute store result score #ap_cy qt run data get entity @s Pos[1] 1
execute store result score #ap_cz qt run data get entity @s Pos[2] 1
execute as @e[type=minecraft:marker,tag=qt_listening,limit=1] store result score #ap_x qt run data get entity @s Pos[0] 1
execute as @e[type=minecraft:marker,tag=qt_listening,limit=1] store result score #ap_y qt run data get entity @s Pos[1] 1
execute as @e[type=minecraft:marker,tag=qt_listening,limit=1] store result score #ap_z qt run data get entity @s Pos[2] 1
scoreboard players operation #ap_x qt -= #ap_cx qt
scoreboard players add #ap_x qt 16
scoreboard players operation #ap_y qt -= #ap_cy qt
scoreboard players remove #ap_y qt 1
scoreboard players operation #ap_z qt -= #ap_cz qt
# Keep the western leg north of both sites, and clear the Crossroads mouth.
scoreboard players operation #ap_lane qt = #ap_z qt
scoreboard players remove #ap_lane qt 24
scoreboard players set #ap_limit qt -96
scoreboard players operation #ap_lane qt < #ap_limit qt
scoreboard players set #ap_total qt -40
scoreboard players operation #ap_total qt -= #ap_lane qt
scoreboard players operation #ap_total qt -= #ap_x qt
scoreboard players operation #ap_total qt += #ap_z qt
scoreboard players operation #ap_total qt -= #ap_lane qt
scoreboard players set #ap_eight qt 8
scoreboard players set #ap_start_y qt 39
scoreboard players operation #ap_delta qt = #ap_y qt
scoreboard players operation #ap_delta qt -= #ap_start_y qt
scoreboard players operation #ap_abs qt = #ap_delta qt
scoreboard players set #ap_neg qt -1
execute if score #ap_abs qt matches ..-1 run scoreboard players operation #ap_abs qt *= #ap_neg qt
# Four blocks of rise per eight-block segment is the steepest supported grade.
scoreboard players set #ap_grade_limit qt 2
scoreboard players operation #ap_abs qt *= #ap_grade_limit qt
execute if score #ap_abs qt > #ap_total qt run return run function quiet_trace:install/approach/fail
scoreboard players set #ap_leg qt 1
scoreboard players set #ap_cursor qt 0
scoreboard players set #ap_travel qt 0
scoreboard players set #ap_wait qt 0
scoreboard players set #ap_phase qt 0
scoreboard players set #ap_failed qt 0
scoreboard players set #ap_clean qt 0
scoreboard players set #approach_pending qt 1
data modify storage quiet_trace:route tickets set value []
