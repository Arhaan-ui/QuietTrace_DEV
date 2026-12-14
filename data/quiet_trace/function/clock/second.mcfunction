scoreboard players set #tick qt 0
execute if score #soundlock qt matches 1.. run scoreboard players remove #soundlock qt 1
execute as @a[gamemode=survival] unless score @s qt_guide_cd matches 0.. run scoreboard players set @s qt_guide_cd 0
execute as @a[gamemode=survival] unless score @s qt_field_cd matches 0.. run scoreboard players set @s qt_field_cd 0
# Advance an echo already in progress before a new field event can start this second.
execute if score #install_pending qt matches 1 if score #build_delay qt matches 1.. run scoreboard players remove #build_delay qt 1
execute if score #install_pending qt matches 1 if score #build_delay qt matches 0 as @e[type=minecraft:marker,tag=qt_origin,limit=1] at @s run function quiet_trace:install/step
execute if entity @a[gamemode=survival] run scoreboard players add #active qt 1
execute if score #active qt matches 20.. unless entity @e[type=minecraft:marker,tag=qt_opening_source] run function quiet_trace:events/origin/opening_scan
# Group-shared guidance cue: one selected guide emits one sound for everyone nearby.
execute as @a[gamemode=survival,tag=qt_guide] at @s if entity @e[type=minecraft:marker,tag=qt_first_camp,distance=..18] run function quiet_trace:story/arm/arrive
execute if score #guidecd qt matches 1.. run scoreboard players remove #guidecd qt 1
execute if score #guidecd qt matches 0 if score #soundlock qt matches 0 if entity @a[gamemode=survival,tag=qt_guide] as @a[gamemode=survival,tag=qt_guide,limit=1,sort=random] at @s run function quiet_trace:story/arm/cue
# Ordinary ambience is group-shared: one nearby player emits one selected sound, then a shared random cooldown prevents overlapping cues.
execute if score #fieldcd qt matches 1.. run scoreboard players remove #fieldcd qt 1
execute if score #fieldcd qt matches 0 if score #soundlock qt matches 0 if score #active qt matches 300.. as @a[gamemode=survival,limit=1,sort=random] at @s run function quiet_trace:events/field/player_scan
execute if entity @a[gamemode=survival] run scoreboard players add #sec10 qt 1
execute if entity @a[gamemode=survival] run scoreboard players add #sec30 qt 1
execute if score #sec10 qt matches 10.. run function quiet_trace:clock/ten_seconds
execute if score #sec30 qt matches 30.. run function quiet_trace:clock/thirty_seconds

# Personal cooldowns and the watcher’s short-lived appearance timer.
execute as @a[gamemode=survival,scores={qt_watch=1..}] run scoreboard players remove @s qt_watch 1
execute if score #watchglobal qt matches 1.. run scoreboard players remove #watchglobal qt 1
# A first, delayed Watcher introduction is armed by approaching the cabin; it does not require a completed puzzle.
execute if score #watch_intro qt matches 1.. run scoreboard players remove #watch_intro qt 1
execute if score #watch_intro qt matches 0 if score #cabin_seen qt matches 1.. if score #soundlock qt matches 0 run function quiet_trace:events/watcher/intro
execute as @e[type=minecraft:armor_stand,tag=qt_watcher] at @s if entity @a[gamemode=survival,distance=..8] if score #soundlock qt matches 0 run function quiet_trace:events/watcher/vanish
execute as @e[type=minecraft:armor_stand,tag=qt_watcher,scores={qt_watch=1..}] run scoreboard players remove @s qt_watch 1
execute as @e[type=minecraft:armor_stand,tag=qt_watcher,scores={qt_watch=..0}] at @s run kill @e[type=minecraft:item_display,tag=qt_watcher_eye,distance=..3]
execute as @e[type=minecraft:armor_stand,tag=qt_watcher,scores={qt_watch=..0}] at @s run kill @e[type=minecraft:item_display,tag=qt_watcher_head,distance=..3]
kill @e[type=minecraft:armor_stand,tag=qt_watcher,scores={qt_watch=..0}]
execute as @a[gamemode=survival] unless score @s qt_watch matches 0.. run scoreboard players set @s qt_watch 0
execute as @a[gamemode=survival] unless score @s qt_echo matches 0.. run scoreboard players set @s qt_echo 0
execute if score #installed qt matches 1 run function quiet_trace:events/trail/scan

# The Watcher keeps a neutral head pose; the two eye pixels are removed with the model.
execute as @e[type=minecraft:armor_stand,tag=qt_watcher,scores={qt_watch=1}] at @s run kill @e[type=minecraft:item_display,tag=qt_watcher_eye,distance=..3]
execute as @e[type=minecraft:armor_stand,tag=qt_watcher,scores={qt_watch=1}] at @s run kill @e[type=minecraft:item_display,tag=qt_watcher_head,distance=..3]
# Advance the one canonical finale once per second.
execute if score #ending qt matches 1 as @e[type=minecraft:marker,tag=qt_final_receiver,limit=1] at @s run function quiet_trace:story/finale/tick

# The sound source is discoverable for a short time; approaching it produces one quiet answer.
execute as @e[type=minecraft:marker,tag=qt_field_source] at @s if entity @a[gamemode=survival,distance=..5] if score #soundlock qt matches 0 run function quiet_trace:events/field/source_found
# Investigation markers age only while at least one survival player is online.
execute if entity @a[gamemode=survival] as @e[type=minecraft:marker,tag=qt_field_source,scores={qt_echo=1..}] run scoreboard players remove @s qt_echo 1
kill @e[type=minecraft:marker,tag=qt_field_source,scores={qt_echo=..0}]
