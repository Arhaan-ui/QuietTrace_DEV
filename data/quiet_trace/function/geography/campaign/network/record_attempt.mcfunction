# Preserve minimal rejection evidence before another corridor clears walk state.
data modify storage quiet_trace:campaign network.lastAttempt set value {}
execute store result storage quiet_trace:campaign network.lastAttempt.variant int 1 run scoreboard players get #cw_variant qt
data modify storage quiet_trace:campaign network.lastAttempt.status set from storage quiet_trace:campaign walk.status
data modify storage quiet_trace:campaign network.lastAttempt.point set value {}
execute if data storage quiet_trace:campaign walk.point.x run data modify storage quiet_trace:campaign network.lastAttempt.point set from storage quiet_trace:campaign walk.point
execute store result storage quiet_trace:campaign network.lastAttempt.siteHit int 1 run scoreboard players get #cp_hit qt
execute store result storage quiet_trace:campaign network.lastAttempt.checkStage int 1 run scoreboard players get #cw_check_stage qt
execute store result storage quiet_trace:campaign network.lastAttempt.terrainBad int 1 run scoreboard players get #cw_bad qt
execute store result storage quiet_trace:campaign network.lastAttempt.delta int 1 run scoreboard players get #cw_delta qt
execute store result storage quiet_trace:campaign network.lastAttempt.bridge int 1 run scoreboard players get #cw_bridge qt
execute store result storage quiet_trace:campaign network.lastAttempt.bridgeSpan int 1 run scoreboard players get #cw_span qt
data modify storage quiet_trace:campaign network.attempts append from storage quiet_trace:campaign network.lastAttempt
