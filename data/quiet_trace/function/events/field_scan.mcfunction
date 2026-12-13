# Backward-compatible wrapper for the shared randomized event scheduler.
execute if score #fieldcd qt matches 0 if score #active qt matches 300.. as @a[gamemode=survival,limit=1,sort=random] at @s run function quiet_trace:events/field/player_scan
