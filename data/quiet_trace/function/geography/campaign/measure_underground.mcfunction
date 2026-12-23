# Low terrain receives a bounded rock cap before excavation. The shaft is graded separately.
execute unless score #cp_y qt matches 5..300 run scoreboard players set #cp_reason qt 5
execute if score #cp_delta qt matches ..-21 run scoreboard players set #cp_reason qt 4
# Shallow water can be isolated by the generated retaining rim. The two
# bearing checks below still reject deep water and unsupported access.
execute if score #cp_shaft qt matches 1 at @s run function quiet_trace:geography/campaign/check_shaft_shore
execute if score #cp_shaft qt matches 1 unless score #cp_delta qt matches -10..10 run scoreboard players set #cp_reason qt 4
scoreboard players operation #cp_floor qt = #cp_y qt
scoreboard players remove #cp_floor qt 60
execute store result storage quiet_trace:campaign work.floor int 1 run scoreboard players get #cp_floor qt
scoreboard players operation #cp_roof qt = #cp_y qt
scoreboard players remove #cp_roof qt 24
execute store result storage quiet_trace:campaign work.roof_low int 1 run scoreboard players get #cp_roof qt
scoreboard players add #cp_roof qt 4
execute store result storage quiet_trace:campaign work.roof_high int 1 run scoreboard players get #cp_roof qt
execute if score #cp_dz qt matches -50.. at @s run function quiet_trace:geography/campaign/check_rock with storage quiet_trace:campaign work
execute if score #cp_stage qt matches 9 run function quiet_trace:sites/pump/survey_sample
execute unless score #cp_reason qt matches 0 run scoreboard players set #cp_bad qt 1
