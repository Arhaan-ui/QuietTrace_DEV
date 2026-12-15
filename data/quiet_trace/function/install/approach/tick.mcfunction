execute unless entity @s[type=minecraft:marker,tag=qt_approach_work] run return 0
execute if score #ap_wait qt matches 1.. run return run scoreboard players remove #ap_wait qt 1
execute if score #ap_phase qt matches 0 unless score #ap_travel qt matches 1.. run return run function quiet_trace:install/approach/plan
execute if score #ap_phase qt matches 0 run return run function quiet_trace:install/approach/plan
execute if score #ap_failed qt matches 1 run return run function quiet_trace:install/approach/abort
function quiet_trace:install/approach/run with storage quiet_trace:approach segment
function quiet_trace:install/approach/release
function quiet_trace:install/approach/advance
