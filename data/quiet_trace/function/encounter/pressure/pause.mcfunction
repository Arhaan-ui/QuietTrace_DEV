# If a run lost its crew or the gate chunk, clear the gauges on the next loaded scan.
execute if score @s qt matches 1.. run scoreboard players set @s qt -1
