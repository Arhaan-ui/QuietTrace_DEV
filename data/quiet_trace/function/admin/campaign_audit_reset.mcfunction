# Reset only the physical spot-check diagnostic.
scoreboard players set #ca_checked qt 0
scoreboard players set #ca_fail qt 0
data modify storage quiet_trace:campaign audit_failures set value []
