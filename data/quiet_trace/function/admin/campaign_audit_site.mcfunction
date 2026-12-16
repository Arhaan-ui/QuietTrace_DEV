# Run with {stage:4..31} after force-loading the saved site and its probe chunks.
$scoreboard players set #ca_stage qt $(stage)
execute unless score #cp_state qt matches 4 run return 0
execute unless score #ca_stage qt matches 4..31 run return 0
scoreboard players operation #ca_index qt = #ca_stage qt
scoreboard players remove #ca_index qt 4
data remove storage quiet_trace:campaign audit_site
execute store result storage quiet_trace:campaign audit_input.index int 1 run scoreboard players get #ca_index qt
function quiet_trace:geography/campaign/audit/load with storage quiet_trace:campaign audit_input
execute unless data storage quiet_trace:campaign audit_site run return 0
function quiet_trace:geography/campaign/audit/run with storage quiet_trace:campaign audit_site
