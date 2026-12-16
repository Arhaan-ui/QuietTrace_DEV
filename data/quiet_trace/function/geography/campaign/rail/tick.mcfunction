scoreboard players operation #cr_dispatch qt = #cr_state qt
execute in minecraft:overworld if score #cr_dispatch qt matches 1 run function quiet_trace:geography/campaign/rail/request
execute in minecraft:overworld if score #cr_dispatch qt matches 2 run function quiet_trace:geography/campaign/rail/poll
execute in minecraft:overworld if score #cr_dispatch qt matches 4 run function quiet_trace:geography/campaign/rail/request
execute in minecraft:overworld if score #cr_dispatch qt matches 5 run function quiet_trace:geography/campaign/rail/poll
