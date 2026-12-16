function quiet_trace:geography/campaign/walk/release with storage quiet_trace:campaign walk.point
scoreboard players set #cw_state qt 6
data modify storage quiet_trace:campaign walk.status set value "partial_requires_inspection"
tellraw @a {text:"Walking pilot paused. Inspect the partial route before recovery.",color:"red"}
