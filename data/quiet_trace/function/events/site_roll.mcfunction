execute store result score #roll qt run random value 1..100
execute if score #visits qt matches ..3 if score #roll qt matches 1..5 run function quiet_trace:events/site_choose
execute if score #visits qt matches 4..7 if score #roll qt matches 1..6 run function quiet_trace:events/site_choose
execute if score #visits qt matches 8..12 if score #roll qt matches 1..7 run function quiet_trace:events/site_choose
execute if score #visits qt matches 13..18 if score #roll qt matches 1..8 run function quiet_trace:events/site_choose
execute if score #visits qt matches 19..24 if score #roll qt matches 1..9 run function quiet_trace:events/site_choose
execute if score #visits qt matches 25..28 if score #roll qt matches 1..10 run function quiet_trace:events/site_choose
