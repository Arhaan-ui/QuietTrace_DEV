# Try a clear sightline. If terrain blocks every candidate, retry rather than consuming the first appearance.
function quiet_trace:events/watcher/silhouette
execute if score #watchspawn qt matches 1.. run scoreboard players set @s qt_watch 900
execute if score #watchspawn qt matches 1.. run scoreboard players set #watchglobal qt 600
execute if score #watchspawn qt matches 0 run scoreboard players set #watch_intro qt 15
