$execute if data storage quiet_trace:campaign walk_links[{from:$(from),to:$(to)}] run scoreboard players set #cw_duplicate qt 1
$execute if data storage quiet_trace:campaign walk_links[{from:$(to),to:$(from)}] run scoreboard players set #cw_duplicate qt 1
