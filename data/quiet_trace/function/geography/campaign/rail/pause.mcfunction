execute if score #cr_owned qt matches 1 run function quiet_trace:geography/campaign/rail/release with storage quiet_trace:campaign rail_point
data modify storage quiet_trace:campaign rail_link.status set value "partial_requires_inspection"
scoreboard players set #cr_state qt 6
tellraw @a {text:"Rail link paused. Inspect the partial construction.",color:"red"}
