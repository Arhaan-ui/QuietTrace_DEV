data modify storage quiet_trace:approach facing set value "west"
data modify storage quiet_trace:approach reverse set value "east"
function quiet_trace:install/approach/segment
execute if score #ap_cursor qt matches 0 run function quiet_trace:install/approach/corner_nw
