scoreboard players set #cp_layout_ok qt 0
function quiet_trace:geography/campaign/generated/check_layout
execute unless score #cp_layout_ok qt matches 1 run return run function quiet_trace:geography/campaign/layout_changed
scoreboard players operation #cp_dispatch qt = #cp_state qt
execute in minecraft:overworld if score #cp_dispatch qt matches 1 run function quiet_trace:geography/campaign/select
execute in minecraft:overworld if score #cp_dispatch qt matches 2 run function quiet_trace:geography/campaign/request
execute in minecraft:overworld if score #cp_dispatch qt matches 3 run function quiet_trace:geography/campaign/poll with storage quiet_trace:campaign work.probe
execute in minecraft:overworld if score #cp_dispatch qt matches 7 run function quiet_trace:geography/campaign/build/ticket
execute in minecraft:overworld if score #cp_dispatch qt matches 8 run function quiet_trace:geography/campaign/build/wait
execute in minecraft:overworld if score #cp_dispatch qt matches 9 run function quiet_trace:geography/campaign/build/prepare
execute in minecraft:overworld if score #cp_dispatch qt matches 10 run function quiet_trace:geography/campaign/build/cavern
execute in minecraft:overworld if score #cp_dispatch qt matches 11 run function quiet_trace:geography/campaign/build/construct
execute in minecraft:overworld if score #cp_dispatch qt matches 12 run function quiet_trace:geography/campaign/build/verify
execute in minecraft:overworld if score #cp_dispatch qt matches 13 run function quiet_trace:geography/campaign/build/release
