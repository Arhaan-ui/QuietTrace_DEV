scoreboard players set #watch_intro qt -1
# The selected player is within 32 blocks of the cabin marker; spawn in that player's local sightline.
execute as @a[gamemode=survival,tag=qt_cabin_approach_heard,scores={qt_watch=0},distance=..32,sort=random,limit=1] at @s run function quiet_trace:events/watcher/intro_player
