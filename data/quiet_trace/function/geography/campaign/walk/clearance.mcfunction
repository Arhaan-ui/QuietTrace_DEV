scoreboard players set #cw_bridge qt 0
scoreboard players set #cw_allow_bridge qt 0
execute if data storage quiet_trace:campaign walk{allowBridge:1} run scoreboard players set #cw_allow_bridge qt 1
execute positioned ~-1 ~ ~-1 run function quiet_trace:geography/campaign/walk/cell
execute positioned ~0 ~ ~-1 run function quiet_trace:geography/campaign/walk/cell
execute positioned ~1 ~ ~-1 run function quiet_trace:geography/campaign/walk/cell
execute positioned ~-1 ~ ~0 run function quiet_trace:geography/campaign/walk/cell
execute positioned ~0 ~ ~0 run function quiet_trace:geography/campaign/walk/cell
execute positioned ~1 ~ ~0 run function quiet_trace:geography/campaign/walk/cell
execute positioned ~-1 ~ ~1 run function quiet_trace:geography/campaign/walk/cell
execute positioned ~0 ~ ~1 run function quiet_trace:geography/campaign/walk/cell
execute positioned ~1 ~ ~1 run function quiet_trace:geography/campaign/walk/cell
