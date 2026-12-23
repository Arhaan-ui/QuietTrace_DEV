# Bound trunk normalization to 32 blocks. If a taller/non-natural column remains,
# the existing bearing and clearance checks still reject it safely.
execute if score @s qt matches 32.. run return 0
execute unless block ~ ~-1 ~ #minecraft:logs run return 0
scoreboard players add @s qt 1
tp @s ~ ~-1 ~
function quiet_trace:geography/campaign/measure_archive_ground_step
