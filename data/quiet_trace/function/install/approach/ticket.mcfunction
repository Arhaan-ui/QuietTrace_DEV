execute store result storage quiet_trace:route point.x int 1 run scoreboard players get #ap_ix qt
execute store result storage quiet_trace:route point.z int 1 run scoreboard players get #ap_iz qt
function quiet_trace:install/approach/ticket_add with storage quiet_trace:route point
