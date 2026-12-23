# Macro lookup only: every executable line contains the supplied site index.
$execute store result storage quiet_trace:campaign network.connectorPrep.siteX int 1 run data get storage quiet_trace:campaign plan.sites[$(index)].x
$execute store result storage quiet_trace:campaign network.connectorPrep.siteZ int 1 run data get storage quiet_trace:campaign plan.sites[$(index)].z
