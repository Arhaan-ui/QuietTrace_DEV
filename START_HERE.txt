THE VALE SURVEY: QUIET TRACE
Minecraft Java Edition 26.3 | Data pack format 121.0

This is the mountain-terrain repair build. It contains the opening Field Camp / Survey Case complex and 28 progressive sites (29 major structures total).

EXISTING TEST WORLD — USE THIS PATH FIRST
1. Back up the world. Replace the old Quiet Trace ZIP in the SERVER world/datapacks folder with this ZIP; remove older copies so only one Quiet Trace pack is enabled.
2. Run /reload and confirm /datapack list enabled shows Quiet Trace.
3. Stand near the original opening camp as an OP and run /function quiet_trace:admin/repair_field_markers. This upgrades or recreates the three tall east-southeast trail cairns.
4. Run /function quiet_trace:admin/repair_entry_beacon. This upgrades the surface beacon over the already-built first underground cabin (for worlds built with the earlier 30-block entry depth).
5. Run /function quiet_trace:admin/retry_missing once. It retries the earliest missing site, starting at Crossroads Junction (stage 14). Wait for the attempt to finish, then run /function quiet_trace:status.
6. Run /function quiet_trace:admin/retry_missing again for the next missing stage. Continue one attempt at a time until status shows no missing sites. If the same stage remains missing after a retry, stop and save the new latest.log; do not spam the command.
7. Do NOT run /function quiet_trace:install again in this existing world. That is for a fresh world and can reset progression or duplicate the opening camp.

FRESH TEST WORLD
1. Put this ZIP in the server world's datapacks folder; do not extract it.
2. Run /reload and /datapack list enabled.
3. Pick a dry Overworld origin. The opening camp builds at the installation location.
4. Run /function quiet_trace:install once as OP; allow the staged installation to complete.
5. Run /function quiet_trace:status.
6. Return to the group and run /function quiet_trace:story/arm_start in Survival to arm randomized directional audio and ground breadcrumbs leading toward the camp.

TRAIL / FIRST CABIN
The first three trail cairns are on an east-southeast line, not due east: nominal offsets are about +320 X / +192 Z, +640 X / +384 Z, and +960 X / +576 Z from the origin; fallback candidate positions are used when one candidate is wet. The old journal's due-east wording was inaccurate; new field notes identify the skewed ESE bearing. The first cabin is intentionally underground. Its tall copper-banded surface mast marks the entry.

MOUNTAIN / CAVE TOLERANCE
- The underground chain now starts at 40 blocks below the surface; the first descent includes a supported 40-block stair run.
- Cave screening samples the actual underground build datum and rejects broad openings, rather than rejecting a site for a single exposed/air sample.
- Underground and surface rail legs accept up to eight blocks of elevation difference, with powered, supported ramp sections and retaining embankments. Greater changes are rejected rather than leaving disconnected rails.
- Surface finale sites receive a 57x57, 18-block-deep deepslate plinth. The terrain screen permits small rises and fills downhill gaps within the footing depth; water/lava checks remain active.

CROSSROADS
The Junction Ledger retains: “Whatever you do at the crossroads, DONT turn left.” This is the Wifies / The World That Doesn't Exist reference. The warning is misleading: the left-hand gate is the only forward progression; the right-hand branch is a return/false route and does not add a survey record.

CAMPAIGN
28 progressive sites plus the opening complex = 29 major structures. The underground railway links the underground sites and returns to the surface for Return Beacon, Relay Hamlet, Mirror Observatory and The Last Survey Gate.

VERIFICATION LIMITS
Static checks cover function references, parser patterns reported in the uploaded log, JSON, block identifiers used by placement commands, fill limits, marker/stage references, cave and elevation checks, rail-ramp dispatch, interactions, audio selectors and Watcher cleanup. This ZIP has not been launched on a live 26.3 server in this environment. Test the existing-world repair on a backup first and complete a clean multiplayer playthrough before Modrinth publication.
