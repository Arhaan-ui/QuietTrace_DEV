# @s is the current trolley. Position remains the aligned quarry datum in every phase.
scoreboard players set #line_rider qt 0
execute on passengers if entity @s[type=minecraft:player,gamemode=survival] if score @s qt_lz_session = #line_id qt run scoreboard players set #line_rider qt 1
execute unless score #line_rider qt matches 1 run return run function quiet_trace:encounter/line/fault
execute if score #line_phase qt matches 4 run return run function quiet_trace:encounter/line/wait
execute unless score #audio_owner qt matches 1 run return run function quiet_trace:encounter/line/fault
execute if score #line_phase qt matches 1 run return run function quiet_trace:encounter/line/travel
execute if score #lz_route qt matches 1.. run return run function quiet_trace:encounter/line/coast
# Brake shoe. Loss of position ends the run instead of letting the clock continue on a moving car.
execute positioned ~18 ~-12 ~ unless entity @s[distance=..0.85] run return run function quiet_trace:encounter/line/fault
execute unless block ~18 ~-12 ~ minecraft:powered_rail[powered=false] run return run function quiet_trace:encounter/line/fault
data merge entity @s {Motion:[0.0d,0.0d,0.0d]}
# Reject displacement during the protected interval. Allow vertical settling before its start.
execute if score #line_phase qt matches 2 store success score #lz_moved qt run data modify storage quiet_trace:line rest set from entity @s Pos
execute if score #line_phase qt matches 2 if score #line_timer qt matches 40.. if score #lz_moved qt matches 1 run return run function quiet_trace:encounter/line/fault
execute if score #line_phase qt matches 3 if block ~18 ~-11 ~-2 minecraft:stone_button[powered=true] run scoreboard players set #lz_brake qt 1
execute if score #line_phase qt matches 2 run return run function quiet_trace:encounter/line/hold
execute if score #line_phase qt matches 3 run function quiet_trace:encounter/line/decision
