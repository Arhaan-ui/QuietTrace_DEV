# Macro index is the exact surveyed site-array index captured by record_attempt.
$data modify storage quiet_trace:campaign network.detourSite set from storage quiet_trace:campaign plan.sites[$(detourIndex)]
