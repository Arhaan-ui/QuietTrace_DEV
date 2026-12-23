# Native campaign survey, routes and manual pilots

The default fresh-world installer now uses the native site survey, staged site builders and campaign route network. It is intended for a disposable fresh world, not an existing survival build. The separate commands below still allow an operator to inspect or run the site and route pilots individually.

## Optional offline proposals

The native survey works without external software. A complete proposal from
`tools/campaign-planner.cjs` can also supply the 28 absolute X/Z anchors. Use
`node tools/import-campaign-plan.cjs proposal.json` on the development PC to
print a vanilla console command. Review it and run it in the disposable server
console before starting `campaign_plan_at` at the proposal's origin. IDs must
match the canonical stage numbers or builder names. Preserve large world seeds
as decimal strings and compare the recorded seed with the world's actual
`/seed` output yourself. The server cannot verify that seed automatically.

The imported coordinates are rechecked against current terrain, site envelopes
and reserves. A rejected imported anchor stops the survey rather than moving the
site. The live datum is recalculated. Offline route geometry, elevations and
bridge or tunnel proposals are not imported or authorized for construction.
The survey snapshots the import when it starts. To return to native candidate
search for a new survey, remove the option with
`data remove storage quiet_trace:campaign options.import`.

## Survey

From an operator account, run `/function quiet_trace:admin/campaign_plan` at the intended origin, or run `function quiet_trace:admin/campaign_plan_at {x:9000,z:9000}` from the server console. Coordinates are absolute block coordinates in the Overworld. The origin and a 128-block square on either side are reserved. Before starting, operators may set additional inclusive reserves in `quiet_trace:campaign options.reserves`, for example `data modify storage quiet_trace:campaign options.reserves set value [{minX:100,maxX:300,minZ:100,maxZ:300}]`. These protect against site placement, not arbitrary construction. `options.seed` can be set to an integer to choose the deterministic search reflection. It is a planning seed, independent of the world seed.

Inspect `function quiet_trace:admin/campaign_status` and `data get storage quiet_trace:campaign plan`. The `plan.search` entries record rejected candidates by overlap, surface, bearing, rock, relief, height, and approach checks. Native search is deterministic and bounded at 217 candidates per site. The opening camp uses a separate campaign-translation list whose final 40 candidates lie on a deterministic 288–320-block ring. Each later site uses 177 near-anchor probes plus 40 compass-balanced probes on a 192–224-block ring; it does not independently inherit the opening's wider translation. These are candidate limits, not guarantees of a suitable site. A survey changes no terrain. It may take considerable time as chunks generate. A failed search does not authorize construction. `function quiet_trace:admin/campaign_cancel` releases survey tickets before construction; it refuses once a site has been built or construction has started.

The exhausted candidate now records its first failing heightmap sample in `plan.failedCandidate.failure` with world-space `x`, `y`, and `z`, plus `reason`, `stage`, and `sample`. `campaign_status` prints the sample coordinates and reason; the surrounding rejection counters remain candidate-level totals. This is diagnostic data only and does not alter candidate eligibility or construction behavior.

## Staged construction

After a complete site survey, the default installer preflights the opening approach and complete route graph before beginning any remote site construction. For manual site building, first run `function quiet_trace:admin/campaign_network_start` once; it preflights the 31 site-to-site links without building anything. Then use `function quiet_trace:admin/campaign_build_site {stage:4}` for one site or `function quiet_trace:admin/campaign_build_sites` for all surveyed sites. After all 28 sites are built, run `campaign_network_start` again to build the saved route plans. These commands modify terrain and are intended only for a disposable fresh world. The stage IDs correspond to existing installation stages 4–31. The pipeline checks the saved layout version, loads its own chunk tickets, checks the surface datum, prepares the site, invokes the existing builder and checks the canonical marker. Underground sites include bounded aquifer sealing. Completed sites are skipped.

Preparation, cavern excavation and top-level builder commands run in ordered batches. Nested builder functions can still perform several operations in one tick. Underground preparation can fill voids and water within a deep foundation and roof cap, and grade the access throat. The sampled bearing checks do not prove every column is supported.

If preflight fails, inspect status and terrain. After tickets have been released, `function quiet_trace:admin/campaign_retry_preflight` clears a preflight-only pause. It does not rerun construction. An interrupted construction remains paused for inspection; `function quiet_trace:admin/campaign_release_tickets` releases only recorded campaign-owned tickets and does not repair or rerun the site. Preserve a world backup before manual recovery. Do not treat marker checks as a complete geometry inspection.

## Default installer route flow

After the opening is verified, the ordinary installer performs the deterministic 28-site survey, then surveys the campaign's 32 generated graph edges before beginning remote site construction. In layout version 5, the graph has 29 pedestrian links and three authored rail links from stages 31→30→29→28. Its 29 nodes are the 28 progressive sites plus a non-progressive opening-camp endpoint connected to stage 4; this access edge does not award progress. Site-only manual network planning (`#cp_install=0`) retains 31 site-to-site edges and skips the opening edge. Trail paths and rail route records are saved in `network.plannedEdges`; the build pass replays those saved records rather than intentionally selecting a different route. The installer marks the campaign installed only after all required site flags and the network-complete state are present.

Use `function quiet_trace:admin/campaign_install_status` and `function quiet_trace:admin/campaign_network_status` to inspect state. A rejected route pauses the installation without setting it installed. `function quiet_trace:admin/campaign_network_retry` retries only a safely rejected survey; a partial route build remains paused for inspection. Do not force success or clear an unknown partial route. Preserve a disposable-world backup before recovery.

Route preflight stages each candidate in bounded ticks and checks its typed, discrete path envelope against every accepted reservation before committing it. Pedestrian reservations distinguish the path surface, required headroom and only the supports the builder will place. Rail reservations include the three-by-three travel corridor and recorded support cells. Shared occupied cells are accepted only for compatible route types at the exact saved connector ID and port coordinates; other incompatible overlaps block the candidate and discard its staged reservation. The candidate list is committed only after all of its checks pass. A fresh survey rebuilds reservation state, and an incomplete graph cannot set `conflictValidation:"clear"`. The only route allowed through the default spawn exclusion is the narrow opening-to-stage-4 trail; optional future-base reserves remain enforced. This is source and regression-test coverage, not proof that every natural terrain route succeeds. The current campaign geometry has no Paper traversal acceptance; walk every pedestrian connection and ride a cart over each rail connection before treating the network as accepted.

No external software is required to survey or build in Minecraft. The Node scripts under `tools` are optional development-time generators and tests; the datapack performs live planning and route-reservation checks itself. Saved plans are tied to their generated layout signature. Changing the layout requires a new disposable world or explicit migration review. Route preflight and staged construction are implemented, but successful full-campaign natural-terrain installation, route traversal, visual approval and release acceptance remain unverified.

## Pedestrian connection pilot

After stages 4 and 5 are built, `function quiet_trace:admin/campaign_walk_plan` surveys one experimental pedestrian link between their saved ports. It checks the centreline against reserved and site bounds, samples a three-block clearance envelope and rejects excessive steps, water, unsupported ground and obstructions. It does not plan railways or replace approved routes. Inspect `data get storage quiet_trace:campaign walk.status` and the stored path. Rejected or unbuilt surveys can be cleared with `function quiet_trace:admin/campaign_walk_cancel`.

`function quiet_trace:admin/campaign_walk_build` explicitly lays the one-block-wide pilot trail in batches, rechecking terrain before each point. A pause requires inspection. After inspecting, `function quiet_trace:admin/campaign_walk_resume` rechecks the pending point. `function quiet_trace:admin/campaign_walk_release` releases the pilot-owned ticket without modifying the partial trail. Preserve a backup before manual recovery. The pilot has no player traversal or visual approval and does not establish a campaign-wide route network.

To survey another pair of already built sites, use
`function quiet_trace:admin/campaign_walk_plan_link {from:4,to:5}`.
The stage numbers refer to saved site IDs. Stage 14 is deliberately excluded because its directional junction requires dedicated interfaces. Links reject unsuitable terrain, incompatible port directions and collisions with site envelopes. They use a simple orthogonal path and do not yet design bridges, tunnels or railways.

After a link is built, run `function quiet_trace:admin/campaign_walk_save` to archive it before planning another. The archive prevents re-planning the same pair in either direction. A partially built link cannot be archived or cancelled through this command. Existing routes and port-to-building transitions still require individual inspection.

For a short shallow-water crossing, explicitly use
`function quiet_trace:admin/campaign_walk_plan_bridge {from:4,to:5}`.
This pilot permits a gravel causeway on bounded stone columns when the
surrounding clearance and bearing checks pass. It rejects water at either
endpoint, unsupported columns and crossings longer than twelve sampled points.
It does not construct a raised bridge or authorize deep-water crossings.
The normal walking commands continue to reject water.

### Terrain and rail interfaces

Small sites and large surface terraces can accept shallow water with sampled subsurface bearing. Their staged preparation builds a water-retaining rim and drains the bounded interior. Large terraces can also fill bounded voids and loose material where deeper bearing was sampled. Generic underground access throats similarly retain shallow water before grading. Relief, subsurface bearing and the full site bounds remain checked. Sampling cannot establish every block's suitability.

Saved plans include explicit absolute `railPorts` for the Crossroads east continuation and the four final surface rail sites. These identify authored track-adjacent positions and facing. Crossroads requires a dedicated connector and its west return is never a progression route. The metadata does not build or verify the connecting tracks.

### Rail pilot

The explicitly invoked rail pilot supports two surveyed, already built ports with an east-facing start and west-facing end. Run `function quiet_trace:admin/rail_link_plan {from:28,to:29}` only when the first site's east port and second site's west port can connect. The numbers are examples of site stages, not a guarantee of alignment. Crossroads exposes only its east continuation to this pilot. It rejects protected bounds and checks clearance, support and the existing rail ends. It can use two level bends with straight approaches and bounded grades away from bends. Bridges and tunnels remain unsupported.

For a disposable fresh-world trial only, `function quiet_trace:admin/rail_link_plan_cut {from:31,to:30}` permits a narrowly bounded cut through natural ground between the saved site envelopes. It only clears tagged natural blocks up to three blocks above the rail datum when the next three blocks are open air. It rejects cuts at either site, over protected areas, and on a sloped rail cell. Surveying does not alter terrain. Inspect the entire stored path before calling the explicit build command. The ordinary planner remains non-destructive. This mode is not designed for player-built terrain or natural cliffs and may safely reject a route that needs a bridge, tunnel or redesigned interface.

Inspect `data get storage quiet_trace:campaign rail_link.status`. After a successful survey, `function quiet_trace:admin/rail_link_build` rechecks each block before construction. A paused build requires inspection and a backup before `function quiet_trace:admin/rail_link_resume`. Archive a built link with `function quiet_trace:admin/rail_link_save`. A rejected or unbuilt survey can be cleared with `function quiet_trace:admin/rail_link_cancel`. These commands do not activate the campaign.

The version 5 default graph includes the camp-to-stage-4 approach. Candidate search remains bounded at 217 offsets per site; opening translation and later site offsets use different radii as described above. This distribution does not relax terrain, support, clearance, overlap or route-conflict checks. A fresh seed-12345 Relay Hamlet retest still exhausted stage 29 safely, before route preflight or construction. A valid saved candidate set does not itself prove that all natural-terrain links succeed, that the Crossroads right return is physically traversable, or that any player/cart has completed a route. Full natural-terrain, restart/recovery, visual and traversal validation remain required. The standalone bridge pilot makes only a bounded, locally supported causeway; it is not a general bridge assembly, and route tunnels are not implemented in this planner.
