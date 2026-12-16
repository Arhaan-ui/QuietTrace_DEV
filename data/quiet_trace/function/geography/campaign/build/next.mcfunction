execute if score #cp_build_stage qt matches 32.. run return run function quiet_trace:geography/campaign/build/sites_done
scoreboard players set #cp_conflict qt 0
function quiet_trace:geography/campaign/generated/already_placed
execute if score #cp_conflict qt matches 0 run return run function quiet_trace:geography/campaign/build/start
scoreboard players add #cp_build_stage qt 1
execute if score #cp_build_stage qt matches ..31 run return run function quiet_trace:geography/campaign/build/next
function quiet_trace:geography/campaign/build/sites_done
