execute if score #cr_state qt matches 1..6 run return 0
# Explicitly build all surveyed sites. Routes and campaign activation remain separate.
execute if score #cw_state qt matches 1..6 run return 0
execute unless score #cp_state qt matches 4 run return 0
execute unless data storage quiet_trace:campaign plan.sites[27] run return 0
execute if score #install_started qt matches 1.. unless data storage quiet_trace:campaign plan.built[0] run return 0
execute if score #install_pending qt matches 1.. run return 0
execute if score #installed qt matches 1.. run return 0
scoreboard players set #cp_auto qt 1
scoreboard players set #cp_build_stage qt 4
function quiet_trace:geography/campaign/build/next
