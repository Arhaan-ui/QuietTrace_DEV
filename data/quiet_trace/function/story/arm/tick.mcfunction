execute if score @s qt_guide_cd matches 1.. run scoreboard players remove @s qt_guide_cd 1
execute if score @s qt_guide_cd matches 0 run function quiet_trace:story/arm/cue
execute at @e[type=minecraft:marker,tag=qt_first_camp,limit=1] if entity @s[distance=..18] run function quiet_trace:story/arm/arrive
