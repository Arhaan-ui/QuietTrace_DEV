# The staged foundation and roof fill bounded voids. Bearing is required
# below the foundation; lava and unrecognised blocks remain disallowed.
$execute if score #cp_pier qt matches 1 positioned ~ $(floor) ~ run function quiet_trace:geography/campaign/check_pier
$execute positioned ~ $(floor) ~ unless block ~ ~ ~ #quiet_trace:campaign_bearing unless block ~ ~ ~ minecraft:air unless block ~ ~ ~ minecraft:cave_air unless block ~ ~ ~ minecraft:water run scoreboard players set #cp_reason qt 3
$execute positioned ~ $(roof_low) ~ unless block ~ ~ ~ #quiet_trace:campaign_bearing unless block ~ ~ ~ minecraft:air unless block ~ ~ ~ minecraft:cave_air unless block ~ ~ ~ minecraft:water run scoreboard players set #cp_reason qt 3
$execute positioned ~ $(roof_high) ~ unless block ~ ~ ~ #quiet_trace:campaign_bearing unless block ~ ~ ~ minecraft:air unless block ~ ~ ~ minecraft:cave_air unless block ~ ~ ~ minecraft:water run scoreboard players set #cp_reason qt 3
