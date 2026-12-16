# Release only the pilot's ticket after inspecting a paused construction.
execute unless score #cw_state qt matches 6 run return 0
execute if score #cw_owned qt matches 1 run function quiet_trace:geography/campaign/walk/release with storage quiet_trace:campaign walk.point
data modify storage quiet_trace:campaign walk.status set value "partial_requires_inspection"
