execute store result score #cp_actual qt run data get entity @s Pos[1] 1
execute store result score #cp_expected qt run data get storage quiet_trace:campaign build.site.surfaceY
execute if score #cp_actual qt = #cp_expected qt run scoreboard players set #cp_ready qt 1
kill @s
