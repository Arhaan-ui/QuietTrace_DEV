execute if entity @s[tag=qt_line_works] run return run function quiet_trace:events/site/line_zero
execute if entity @s[tag=qt_archive] run return run function quiet_trace:events/site/profile/archive
execute if entity @s[tag=qt_listening] run return run function quiet_trace:events/site/profile/listening
execute if entity @s[tag=qt_pump] run return run function quiet_trace:events/site/profile/pump
execute if entity @s[tag=qt_settlement] run return run function quiet_trace:events/site/profile/settlement
execute if entity @s[tag=qt_dormitory] run return run function quiet_trace:events/site/profile/dormitory
execute if entity @s[tag=qt_carriage_hall] run return run function quiet_trace:events/site/profile/carriage_hall
execute if entity @s[tag=qt_pressure_works] run return run function quiet_trace:events/site/profile/pressure_works
execute if entity @s[tag=qt_freight_lift] run return run function quiet_trace:events/site/profile/freight_lift
execute if entity @s[tag=qt_flood_gauge_hall] run return run function quiet_trace:events/site/profile/flood_gauge_hall
execute if entity @s[tag=qt_last_underground_terminus] run return run function quiet_trace:events/site/profile/last_underground_terminus
execute if entity @s[tag=qt_relay_hamlet] run return run function quiet_trace:events/site/profile/relay_hamlet
execute if entity @s[tag=qt_mirror_observatory] run return run function quiet_trace:events/site/profile/mirror_observatory
execute if entity @s[tag=qt_last_survey_gate] run return run function quiet_trace:events/site/profile/last_survey_gate
# One site-local cue per event. Early survey sounds, deep-network response, and surface-return response are separate pools.
execute if score #visits qt matches ..18 store result score #roll2 qt run random value 1..8
execute if score #visits qt matches ..18 if score #roll2 qt matches 1 run function quiet_trace:events/site/steps
execute if score #visits qt matches ..18 if score #roll2 qt matches 2 run function quiet_trace:events/site/mining
execute if score #visits qt matches ..18 if score #roll2 qt matches 3 unless entity @s[tag=qt_camp] run function quiet_trace:events/site/door
execute if score #visits qt matches ..18 if score #roll2 qt matches 3 if entity @s[tag=qt_camp] run function quiet_trace:events/site/echo
execute if score #visits qt matches ..18 if score #roll2 qt matches 4 run function quiet_trace:events/site/metal
execute if score #visits qt matches ..18 if score #roll2 qt matches 5 run function quiet_trace:events/site/candle
execute if score #visits qt matches ..18 if score #roll2 qt matches 6 run function quiet_trace:events/site/room
execute if score #visits qt matches ..18 if score #roll2 qt matches 7 run function quiet_trace:events/site/echo
execute if score #visits qt matches ..18 if score #roll2 qt matches 8 if entity @s[tag=qt_quarry] run function quiet_trace:events/site/line_zero
execute if score #visits qt matches ..18 if score #roll2 qt matches 8 unless entity @s[tag=qt_quarry] run function quiet_trace:events/site/echo

# The fifth record changes the sound field: empty rail, copied paper, dry pressure, and distant room tone.
execute if score #visits qt matches 19..24 store result score #late_site_roll qt run random value 1..4
execute if score #visits qt matches 19..24 if score #late_site_roll qt matches 1 run function quiet_trace:events/site/late_rail
execute if score #visits qt matches 19..24 if score #late_site_roll qt matches 2 run function quiet_trace:events/site/late_archive
execute if score #visits qt matches 19..24 if score #late_site_roll qt matches 3 run function quiet_trace:events/site/late_pressure
execute if score #visits qt matches 19..24 if score #late_site_roll qt matches 4 run function quiet_trace:events/site/late_empty_room

# The final surface record adds wire resonance, reflected chimes, distant bells and soft static.
execute if score #visits qt matches 25..28 store result score #late_site_roll qt run random value 1..4
execute if score #visits qt matches 25..28 if score #late_site_roll qt matches 1 run function quiet_trace:events/site/surface_wire
execute if score #visits qt matches 25..28 if score #late_site_roll qt matches 2 run function quiet_trace:events/site/surface_reflection
execute if score #visits qt matches 25..28 if score #late_site_roll qt matches 3 run function quiet_trace:events/site/surface_bell
execute if score #visits qt matches 25..28 if score #late_site_roll qt matches 4 run function quiet_trace:events/site/surface_static

# Site-local silence narrows gradually with evidence, but never permits stacked events.
execute if score #visits qt matches ..3 run scoreboard players set @s qt_cd 36
execute if score #visits qt matches 4..7 run scoreboard players set @s qt_cd 30
execute if score #visits qt matches 8..12 run scoreboard players set @s qt_cd 25
execute if score #visits qt matches 13..18 run scoreboard players set @s qt_cd 20
execute if score #visits qt matches 19..24 run scoreboard players set @s qt_cd 16
execute if score #visits qt matches 25..28 run scoreboard players set @s qt_cd 12

# During the surface return, distant site sounds become slightly more frequent. The shared lock prevents overlap.
