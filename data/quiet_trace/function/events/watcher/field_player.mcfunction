function quiet_trace:events/watcher/silhouette
execute if score #watchspawn qt matches 1.. run scoreboard players set @s qt_watch 900
execute if score #watchspawn qt matches 1.. run scoreboard players set #watchglobal qt 720
