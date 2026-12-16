function quiet_trace:geography/campaign/release with storage quiet_trace:campaign work.probe
execute if score #cp_bad qt matches 1 run return run function quiet_trace:geography/campaign/reject
data remove storage quiet_trace:campaign work.samples[0]
scoreboard players add #cp_sample qt 1
scoreboard players set #cp_state qt 2
