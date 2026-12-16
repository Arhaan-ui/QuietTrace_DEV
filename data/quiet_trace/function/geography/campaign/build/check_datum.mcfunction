# Underground builders take a surface datum and apply their own depth.
scoreboard players set #cp_datum_bad qt 0
execute unless data storage quiet_trace:campaign build.site.y run scoreboard players set #cp_datum_bad qt 1
execute unless data storage quiet_trace:campaign build.site.surfaceY run scoreboard players set #cp_datum_bad qt 1
execute store result score #cp_datum_y qt run data get storage quiet_trace:campaign build.site.y
execute store result score #cp_datum_surface qt run data get storage quiet_trace:campaign build.site.surfaceY
execute unless score #cp_datum_y qt = #cp_datum_surface qt run scoreboard players set #cp_datum_bad qt 1
