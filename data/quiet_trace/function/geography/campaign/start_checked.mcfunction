execute if score #install_started qt matches 1.. unless score #cp_installer qt matches 1 run return run tellraw @a {text:"Campaign survey requires a fresh installation.",color:"red"}
execute if score #installed qt matches 1.. run return 0
execute if score #nc_state qt matches 1..4 run return 0
execute if score #cp_state qt matches 1..15 run return run tellraw @a {text:"A campaign survey already exists. Check campaign_status first.",color:"yellow"}
execute store result score #cp_ox qt run data get entity @s Pos[0] 1
execute store result score #cp_oz qt run data get entity @s Pos[2] 1
execute unless score #cp_ox qt matches -29990000..29990000 run return 0
execute unless score #cp_oz qt matches -29990000..29990000 run return 0
scoreboard players set #ci_ok qt 1
execute if data storage quiet_trace:campaign options.import run function quiet_trace:geography/campaign/import/validate
execute unless score #ci_ok qt matches 1 run return run tellraw @a {text:"Imported plan is invalid or its origin differs. Check campaign import settings.",color:"red"}
scoreboard players set #cn_state qt 0
scoreboard players set #cn_edge qt 0
scoreboard players set #cn_preflight qt 0
scoreboard players set #cn_preflight_done qt 0
scoreboard players set #cn_probe_phase qt 0
scoreboard players set #cn_rail_phase qt 0
scoreboard players set #cn_rail_index qt 0
scoreboard players set #cw_state qt 0
scoreboard players set #cw_variant qt 0
data remove storage quiet_trace:campaign network
data remove storage quiet_trace:campaign walk
data remove storage quiet_trace:campaign walk_input
data remove storage quiet_trace:campaign walk_links
data modify storage quiet_trace:campaign plan set value {version:1,origin:{},shift:{x:0,z:0},sites:[],reserves:[]}
data modify storage quiet_trace:campaign survey_owned set value []
execute if data storage quiet_trace:campaign options.import run data modify storage quiet_trace:campaign plan.import set from storage quiet_trace:campaign options.import
function quiet_trace:geography/campaign/generated/initialize
execute store result storage quiet_trace:campaign plan.origin.x int 1 run scoreboard players get #cp_ox qt
execute store result storage quiet_trace:campaign plan.origin.z int 1 run scoreboard players get #cp_oz qt
function quiet_trace:geography/campaign/save_opening_port
scoreboard players set #cp_seed qt 0
execute if data storage quiet_trace:campaign options.seed store result score #cp_seed qt run data get storage quiet_trace:campaign options.seed
execute store result storage quiet_trace:campaign plan.seed int 1 run scoreboard players get #cp_seed qt
scoreboard players operation #cp_minx qt = #cp_ox qt
scoreboard players remove #cp_minx qt 128
scoreboard players operation #cp_maxx qt = #cp_ox qt
scoreboard players add #cp_maxx qt 128
scoreboard players operation #cp_minz qt = #cp_oz qt
scoreboard players remove #cp_minz qt 128
scoreboard players operation #cp_maxz qt = #cp_oz qt
scoreboard players add #cp_maxz qt 128
data modify storage quiet_trace:campaign plan.reserves append value {}
execute store result storage quiet_trace:campaign plan.reserves[0].minX int 1 run scoreboard players get #cp_minx qt
execute store result storage quiet_trace:campaign plan.reserves[0].maxX int 1 run scoreboard players get #cp_maxx qt
execute store result storage quiet_trace:campaign plan.reserves[0].minZ int 1 run scoreboard players get #cp_minz qt
execute store result storage quiet_trace:campaign plan.reserves[0].maxZ int 1 run scoreboard players get #cp_maxz qt
execute if data storage quiet_trace:campaign options.reserves run data modify storage quiet_trace:campaign plan.reserves append from storage quiet_trace:campaign options.reserves[]
scoreboard players set #cp_stage qt 4
scoreboard players set #cp_try qt 0
scoreboard players set #cp_sx qt 0
scoreboard players set #cp_sz qt 0
function quiet_trace:geography/campaign/stats/reset
scoreboard players set #cp_own qt 0
scoreboard players set #cp_state qt 1
tellraw @a {text:"Campaign terrain survey started. No structures will be placed.",color:"gray"}
