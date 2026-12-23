# The two surface builders may extend their exact foundation footprint by at
# most four blocks to reach bearing. The replace tag excludes water and stone.
$execute if data storage quiet_trace:campaign build.site{stage:4} in minecraft:overworld positioned $(x) $(y) $(z) run fill ~-11 ~-15 ~-11 ~11 ~-12 ~11 minecraft:cobbled_deepslate replace #quiet_trace:campaign_foundation_fillable
$execute if data storage quiet_trace:campaign build.site{stage:6} in minecraft:overworld positioned $(x) $(y) $(z) run fill ~-21 ~-15 ~-9 ~12 ~-12 ~7 minecraft:cobbled_deepslate replace #quiet_trace:campaign_foundation_fillable
