# Quiet Trace development preview

A quiet survival world holds the remains of an expedition. Follow the survey equipment, compare what the previous crew recorded and decide which traces belong together.

## Disposable playtest

1. Use Minecraft Java Edition or Paper 26.3 with Java 25. Use a fresh disposable Overworld without other datapacks when diagnosing a defect.
2. Run `pwsh -NoProfile -File tools/build_release.ps1 -WriteArchive` from the project root. Place the resulting ZIP in the world datapacks directory. Omit `-WriteArchive` to check packaging in memory.
3. Load the world and check `/datapack list enabled`. Pick a dry opening site in the Overworld. Run `/function quiet_trace:install` once.
4. Check `/function quiet_trace:status`. A paused installation reports its failed stage. Inspect that stage and the logs before trying `/function quiet_trace:admin/retry_missing` from the origin.
5. Return to Survival with your group. Play without opening the developer files. An operator can use `/function quiet_trace:story/arm_start` near the group to enable directional cues toward camp.

The player target is two to five people. Solo is included in acceptance testing. Bring ordinary survival supplies. Controls and evidence are provided in the world.

## Compatibility and distribution

The Watcher uses vanilla assets. The datapack has no client mod dependency. New encounter geometry is installed on fresh layouts. An older installation retains the earlier geometry and can require an operator audio review. Keep an independent backup before updating any test copy.

This preview awaits a Paper playthrough, rendered structure review, multiplayer trials and sound sign-off. Confirm owner-approved licensing and attribution before publicly distributing the pack. The packaging script includes only the pack metadata and data directory.
