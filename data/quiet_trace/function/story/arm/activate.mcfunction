# Enrol nearby players using the recorded cabin position.
execute unless data storage quiet_trace:geography cabin.x run return 0
execute as @a[gamemode=survival,distance=..32,tag=!qt_cabin_guided] run function quiet_trace:story/arm/join
