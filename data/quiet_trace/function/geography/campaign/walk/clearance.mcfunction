scoreboard players set #cw_bridge qt 0
scoreboard players set #cw_allow_bridge qt 0
execute if data storage quiet_trace:campaign walk{allowBridge:1} run scoreboard players set #cw_allow_bridge qt 1
# This is a narrow hiking trail. Survey exactly the centerline that construction uses;
# adjacent terrain and existing buildings are not part of its clearance envelope.
function quiet_trace:geography/campaign/walk/cell
