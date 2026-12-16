# Explicit experimental link. Stage 14 needs its dedicated junction interfaces.
scoreboard players set #cw_allow_bridge qt 0
$scoreboard players set #cw_from qt $(from)
$scoreboard players set #cw_to qt $(to)
function quiet_trace:geography/campaign/walk/select_link
