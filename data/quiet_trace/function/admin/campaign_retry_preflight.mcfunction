# Retry only a failed preflight, before any construction was started.
execute unless score #cp_state qt matches 14 run return 0
execute unless data storage quiet_trace:campaign build{outcome:"preflight_failed"} run return 0
execute if data storage quiet_trace:campaign build.owned[0] run return 0
execute unless score #cp_seal qt matches 0 run return 0
execute unless data storage quiet_trace:campaign plan.sites[27] run return 0
scoreboard players set #cp_state qt 4
tellraw @a {text:"Preflight pause cleared. Inspect the terrain before retrying the site.",color:"yellow"}
