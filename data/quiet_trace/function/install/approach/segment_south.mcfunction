data modify storage quiet_trace:approach facing set value "south"
data modify storage quiet_trace:approach reverse set value "north"
function quiet_trace:install/approach/segment
execute if score #ap_cursor qt matches 0 run function quiet_trace:install/approach/corner_ws
