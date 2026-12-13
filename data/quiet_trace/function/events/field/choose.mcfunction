# The sound pool widens with evidence. Exactly one event function is chosen per cue.
scoreboard players set #roll qt 0
execute if score #visits qt matches ..3 store result score #roll qt run random value 1..4
execute if score #visits qt matches 4..7 store result score #roll qt run random value 1..6
execute if score #visits qt matches 8..12 store result score #roll qt run random value 1..8
execute if score #visits qt matches 13..18 store result score #roll qt run random value 1..10
execute if score #visits qt matches 19..24 store result score #roll qt run random value 1..12
execute if score #visits qt matches 25..28 store result score #roll qt run random value 1..12
execute if score #roll qt matches 1 run function quiet_trace:events/field/steps
execute if score #roll qt matches 2 run function quiet_trace:events/field/mining
execute if score #roll qt matches 3 run function quiet_trace:events/field/wood
execute if score #roll qt matches 4 run function quiet_trace:events/field/chime
execute if score #roll qt matches 5 run function quiet_trace:events/field/nearby
execute if score #roll qt matches 6 run function quiet_trace:events/field/record
execute if score #roll qt matches 7 run function quiet_trace:events/field/rail_echo
execute if score #roll qt matches 8 run function quiet_trace:events/field/copy_latch
execute if score #roll qt matches 9 run function quiet_trace:events/field/chain_tick
execute if score #roll qt matches 10 run function quiet_trace:events/field/sculk_click
execute if score #roll qt matches 11 run function quiet_trace:events/field/low_pulse
execute if score #roll qt matches 12 run function quiet_trace:events/field/anchor_echo

# One event is followed by a shared randomized silence. The interval narrows as more of the record is recovered.
scoreboard players set #fieldcd qt 0
execute if score #visits qt matches ..3 store result score #fieldcd qt run random value 110..175
execute if score #visits qt matches 4..7 store result score #fieldcd qt run random value 90..150
execute if score #visits qt matches 8..12 store result score #fieldcd qt run random value 75..130
execute if score #visits qt matches 13..18 store result score #fieldcd qt run random value 60..110
execute if score #visits qt matches 19..24 store result score #fieldcd qt run random value 50..95
execute if score #visits qt matches 25..28 store result score #fieldcd qt run random value 40..80
scoreboard players set #soundlock qt 8
