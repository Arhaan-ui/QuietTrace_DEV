# Explicitly allow a short, supported pedestrian causeway across shallow water.
$scoreboard players set #cw_from qt $(from)
$scoreboard players set #cw_to qt $(to)
scoreboard players set #cw_allow_bridge qt 1
function quiet_trace:geography/campaign/walk/select_link
