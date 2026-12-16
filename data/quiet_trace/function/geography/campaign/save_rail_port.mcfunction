execute unless data storage quiet_trace:campaign work.rail_pending[0] run return 0
execute store result score #cp_railx qt run data get storage quiet_trace:campaign work.rail_pending[0].dx
execute store result score #cp_railz qt run data get storage quiet_trace:campaign work.rail_pending[0].dz
execute store result score #cp_raily qt run data get storage quiet_trace:campaign work.rail_pending[0].dy
scoreboard players operation #cp_railx qt += #cp_x qt
scoreboard players operation #cp_railz qt += #cp_z qt
scoreboard players operation #cp_raily qt += #cp_y qt
data modify storage quiet_trace:campaign work.result.railPorts append value {}
execute store result storage quiet_trace:campaign work.result.railPorts[-1].x int 1 run scoreboard players get #cp_railx qt
execute store result storage quiet_trace:campaign work.result.railPorts[-1].z int 1 run scoreboard players get #cp_railz qt
execute store result storage quiet_trace:campaign work.result.railPorts[-1].y int 1 run scoreboard players get #cp_raily qt
data modify storage quiet_trace:campaign work.result.railPorts[-1].face set from storage quiet_trace:campaign work.rail_pending[0].face
data remove storage quiet_trace:campaign work.rail_pending[0]
function quiet_trace:geography/campaign/save_rail_port
