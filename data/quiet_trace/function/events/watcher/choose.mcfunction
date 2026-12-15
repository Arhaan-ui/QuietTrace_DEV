# The still figure becomes more likely as the survey progresses. It never attacks or follows.
scoreboard players set #watchspawn qt -1
execute store result score #roll qt run random value 1..100
execute if score #visits qt matches ..3 if score #roll qt matches 1..84 run function quiet_trace:events/watcher/silhouette
execute if score #visits qt matches 4..6 if score #roll qt matches 1..88 run function quiet_trace:events/watcher/silhouette
execute if score #visits qt matches 7.. if score #roll qt matches 1..92 run function quiet_trace:events/watcher/silhouette
execute if score #roll qt matches 85..96 if score #visits qt matches ..3 run function quiet_trace:events/watcher/footsteps
execute if score #roll qt matches 89..96 if score #visits qt matches 4..6 run function quiet_trace:events/watcher/footsteps
execute if score #roll qt matches 93..97 if score #visits qt matches 7.. run function quiet_trace:events/watcher/footsteps
execute if score #roll qt matches 97..100 if score #visits qt matches ..6 run function quiet_trace:events/watcher/chime
execute if score #roll qt matches 98..100 if score #visits qt matches 7.. run function quiet_trace:events/watcher/chime
# A blocked sightline can be retried without consuming the full cooldown.
execute if score #watchspawn qt matches 0 run scoreboard players set @s qt_watch 15
execute if score #watchspawn qt matches 0 run return 0
scoreboard players set @s qt_watch 900
execute if score #visits qt matches ..3 run scoreboard players set #watchglobal qt 720
execute if score #visits qt matches 4..7 run scoreboard players set #watchglobal qt 600
execute if score #visits qt matches 8..12 run scoreboard players set #watchglobal qt 540
execute if score #visits qt matches 13..18 run scoreboard players set #watchglobal qt 450
execute if score #visits qt matches 19..24 run scoreboard players set #watchglobal qt 360
execute if score #visits qt matches 25..28 run scoreboard players set #watchglobal qt 300
