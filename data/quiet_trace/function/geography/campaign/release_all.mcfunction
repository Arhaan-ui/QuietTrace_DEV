execute unless data storage quiet_trace:campaign survey_owned[0] run return 0
function quiet_trace:geography/campaign/release_owned with storage quiet_trace:campaign survey_owned[0]
data remove storage quiet_trace:campaign survey_owned[0]
function quiet_trace:geography/campaign/release_all
