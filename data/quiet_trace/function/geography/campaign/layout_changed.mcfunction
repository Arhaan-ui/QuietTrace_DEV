execute if score #cp_state qt matches 3 run function quiet_trace:geography/campaign/release with storage quiet_trace:campaign work.probe
function quiet_trace:geography/campaign/release_all
execute if score #cp_state qt matches 7..13 run return run function quiet_trace:geography/campaign/build/interrupted
scoreboard players set #cp_state qt 6
tellraw @a {text:"Campaign layout changed. Cancel and repeat the survey before building.",color:"red"}
