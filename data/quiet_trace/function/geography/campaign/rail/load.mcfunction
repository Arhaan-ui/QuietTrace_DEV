$execute unless score #placed_$(from) qt matches 1 run return 0
$execute unless score #placed_$(to) qt matches 1 run return 0
$scoreboard players set #cr_i qt $(from)
scoreboard players remove #cr_i qt 4
execute store result storage quiet_trace:campaign rail_input.index int 1 run scoreboard players get #cr_i qt
scoreboard players set #cr_port qt 1
execute if score #cr_from qt matches 14 run scoreboard players set #cr_port qt 0
execute store result storage quiet_trace:campaign rail_input.port int 1 run scoreboard players get #cr_port qt
function quiet_trace:geography/campaign/rail/load_from with storage quiet_trace:campaign rail_input
$scoreboard players set #cr_i qt $(to)
scoreboard players remove #cr_i qt 4
execute store result storage quiet_trace:campaign rail_input.index int 1 run scoreboard players get #cr_i qt
function quiet_trace:geography/campaign/rail/load_to with storage quiet_trace:campaign rail_input
execute unless data storage quiet_trace:campaign rail_input.a.x run return 0
execute unless data storage quiet_trace:campaign rail_input.a.y run return 0
execute unless data storage quiet_trace:campaign rail_input.a.z run return 0
execute unless data storage quiet_trace:campaign rail_input.b.x run return 0
execute unless data storage quiet_trace:campaign rail_input.b.y run return 0
execute unless data storage quiet_trace:campaign rail_input.b.z run return 0
execute if data storage quiet_trace:campaign rail_input.a{face:"east"} if data storage quiet_trace:campaign rail_input.b{face:"west"} run scoreboard players set #cr_ok qt 1
