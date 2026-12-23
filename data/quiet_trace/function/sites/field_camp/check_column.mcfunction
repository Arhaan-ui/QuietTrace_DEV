# Measure the real terrain height at the occupied or adjacent column.
execute unless loaded ~ ~ ~ run return run scoreboard players set #opening_fit qt 0
scoreboard players set #opening_scan_depth qt 0
execute positioned over motion_blocking_no_leaves run function quiet_trace:sites/field_camp/measure_column
execute unless score #opening_fit qt matches 1 run return 0
scoreboard players operation #opening_expected_y qt = #opening_anchor_y qt
$scoreboard players set #opening_offset_y qt $(dy)
scoreboard players operation #opening_expected_y qt += #opening_offset_y qt
scoreboard players operation #opening_delta qt = #opening_surface_y qt
scoreboard players operation #opening_delta qt -= #opening_expected_y qt
$execute unless score #opening_delta qt matches $(min)..$(max) run scoreboard players set #opening_fit qt 0
