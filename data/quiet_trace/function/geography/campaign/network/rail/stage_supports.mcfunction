# The builder records only supports it will actually place; read at most three
# offsets from the persisted route point and stage each one in this tick.
execute if data storage quiet_trace:campaign network.railPoint.support[0] run data modify storage quiet_trace:campaign network.supportProbe.index set value 0
execute if data storage quiet_trace:campaign network.railPoint.support[0] run function quiet_trace:geography/campaign/network/rail/load_support with storage quiet_trace:campaign network.supportProbe
execute if data storage quiet_trace:campaign network.railPoint.support[1] run data modify storage quiet_trace:campaign network.supportProbe.index set value 1
execute if data storage quiet_trace:campaign network.railPoint.support[1] run function quiet_trace:geography/campaign/network/rail/load_support with storage quiet_trace:campaign network.supportProbe
execute if data storage quiet_trace:campaign network.railPoint.support[2] run data modify storage quiet_trace:campaign network.supportProbe.index set value 2
execute if data storage quiet_trace:campaign network.railPoint.support[2] run function quiet_trace:geography/campaign/network/rail/load_support with storage quiet_trace:campaign network.supportProbe
