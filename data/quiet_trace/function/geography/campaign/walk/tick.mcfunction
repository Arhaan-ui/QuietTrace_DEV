scoreboard players operation #cw_dispatch qt = #cw_state qt
execute in minecraft:overworld if score #cw_dispatch qt matches 1 run function quiet_trace:geography/campaign/walk/request
execute in minecraft:overworld if score #cw_dispatch qt matches 2 run function quiet_trace:geography/campaign/walk/poll
execute in minecraft:overworld if score #cw_dispatch qt matches 4 run function quiet_trace:geography/campaign/walk/build_request
execute in minecraft:overworld if score #cw_dispatch qt matches 5 run function quiet_trace:geography/campaign/walk/build_poll
