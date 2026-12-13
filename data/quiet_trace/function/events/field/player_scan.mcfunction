# One shared roll. Quiet outcomes receive a short retry; an audible cue receives a longer story-stage cooldown.
execute store result score #roll2 qt run random value 1..100
execute if score #visits qt matches ..3 if score #roll2 qt matches 1..28 run function quiet_trace:events/field/choose
execute if score #visits qt matches 4..7 if score #roll2 qt matches 1..34 run function quiet_trace:events/field/choose
execute if score #visits qt matches 8..12 if score #roll2 qt matches 1..38 run function quiet_trace:events/field/choose
execute if score #visits qt matches 13..18 if score #roll2 qt matches 1..43 run function quiet_trace:events/field/choose
execute if score #visits qt matches 19..24 if score #roll2 qt matches 1..48 run function quiet_trace:events/field/choose
execute if score #visits qt matches 25..28 if score #roll2 qt matches 1..52 run function quiet_trace:events/field/choose
execute if score #fieldcd qt matches 0 run execute store result score #fieldcd qt run random value 10..25
