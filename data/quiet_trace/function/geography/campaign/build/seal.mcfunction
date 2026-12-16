# One bounded tile per tick. Interruption leaves the build paused.
scoreboard players set #cp_state qt 15
function quiet_trace:geography/campaign/build/run_seal with storage quiet_trace:campaign build.site
scoreboard players add #cp_seal qt 1
scoreboard players set #cp_state qt 9
