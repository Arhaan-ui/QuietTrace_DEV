scoreboard players set #nc_age qt 0
scoreboard players add #nc_try qt 1
scoreboard players operation #nc_x qt = #nc_ox qt
scoreboard players operation #nc_z qt = #nc_oz qt
execute if score #nc_pick qt matches 0 run scoreboard players add #nc_x qt 2152
execute if score #nc_pick qt matches 0 run scoreboard players add #nc_z qt 836
execute if score #nc_pick qt matches 1 run scoreboard players add #nc_x qt 2064
execute if score #nc_pick qt matches 1 run scoreboard players add #nc_z qt 928
execute if score #nc_pick qt matches 2 run scoreboard players add #nc_x qt 2256
execute if score #nc_pick qt matches 2 run scoreboard players add #nc_z qt 672
execute if score #nc_pick qt matches 3 run scoreboard players add #nc_x qt 2048
execute if score #nc_pick qt matches 3 run scoreboard players add #nc_z qt 640
execute if score #nc_pick qt matches 4 run scoreboard players add #nc_x qt 2376
execute if score #nc_pick qt matches 4 run scoreboard players add #nc_z qt 960
execute if score #nc_pick qt matches 5 run scoreboard players add #nc_x qt 2016
execute if score #nc_pick qt matches 5 run scoreboard players add #nc_z qt 1088
execute if score #nc_pick qt matches 6 run scoreboard players add #nc_x qt 2468
execute if score #nc_pick qt matches 6 run scoreboard players add #nc_z qt 920
execute if score #nc_pick qt matches 7 run scoreboard players add #nc_x qt 1828
execute if score #nc_pick qt matches 7 run scoreboard players add #nc_z qt 704
execute if score #nc_pick qt matches 8 run scoreboard players add #nc_x qt 2212
execute if score #nc_pick qt matches 8 run scoreboard players add #nc_z qt 568
execute if score #nc_pick qt matches 9 run scoreboard players add #nc_x qt 2312
execute if score #nc_pick qt matches 9 run scoreboard players add #nc_z qt 768
execute if score #nc_pick qt matches 10 run scoreboard players add #nc_x qt 1904
execute if score #nc_pick qt matches 10 run scoreboard players add #nc_z qt 840
execute if score #nc_pick qt matches 11 run scoreboard players add #nc_x qt 2456
execute if score #nc_pick qt matches 11 run scoreboard players add #nc_z qt 680
data modify storage quiet_trace:north_cut candidate set value {facing:"east",envelope:[-24,-24,-16,23,15,15],connectors:{north:[-11,0,-16],south:[2,0,15]},status:"waiting"}
execute store result storage quiet_trace:north_cut candidate.x int 1 run scoreboard players get #nc_x qt
execute store result storage quiet_trace:north_cut candidate.z int 1 run scoreboard players get #nc_z qt
execute store result storage quiet_trace:north_cut candidate.index int 1 run scoreboard players get #nc_pick qt
scoreboard players operation #nc_min_x qt = #nc_x qt
scoreboard players remove #nc_min_x qt 24
scoreboard players operation #nc_max_x qt = #nc_x qt
scoreboard players add #nc_max_x qt 23
scoreboard players operation #nc_min_z qt = #nc_z qt
scoreboard players remove #nc_min_z qt 16
scoreboard players operation #nc_max_z qt = #nc_z qt
scoreboard players add #nc_max_z qt 15
execute if score #reserve_min_x qt <= #nc_max_x qt if score #reserve_max_x qt >= #nc_min_x qt if score #reserve_min_z qt <= #nc_max_z qt if score #reserve_max_z qt >= #nc_min_z qt run scoreboard players set #nc_state qt 2
execute if score #nc_state qt matches 2 run data modify storage quiet_trace:north_cut candidate.status set value "reserved"
execute unless score #nc_x qt matches -29999950..29999950 run data modify storage quiet_trace:north_cut candidate.status set value "world_limit"
execute unless score #nc_z qt matches -29999950..29999950 run data modify storage quiet_trace:north_cut candidate.status set value "world_limit"
execute if data storage quiet_trace:north_cut {candidate:{status:"world_limit"}} run scoreboard players set #nc_state qt 2
execute if score #nc_state qt matches 2 run return 0
function quiet_trace:geography/north_cut/load_candidate with storage quiet_trace:north_cut candidate
