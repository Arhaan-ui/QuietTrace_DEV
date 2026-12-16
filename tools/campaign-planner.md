# Offline campaign planner

The planner is a review tool. It does not modify Minecraft worlds or generate terrain samples. Its complete site proposals can be converted with `tools/import-campaign-plan.cjs` for the experimental live survey described in [campaign-live.md](campaign-live.md). The live survey rechecks anchors; route proposals are not imported. The normal installer still uses its authored layout.

Run `node tools/campaign-planner.cjs input.json`. The process returns a nonzero exit status if it cannot place every requested site or link. Redirect output only to a new review file. Preserve the input and output together for reproducibility.

The input contains `worldSeed`, `seed` for candidate ordering, `origin:{x,z}`, `limits:{minY,maxY}`, and `protected` rectangles with inclusive `minX,maxX,minZ,maxZ`. Supply the approved spawn and base reserves. The `terrain` object is keyed by absolute integer `"x,z"` and must contain every column examined. Each column supplies `surface` as the highest solid block Y, `bearing` as the measured supporting solid Y, booleans `water,lava,cave`, and `waterDepth` when water is present. Missing data rejects a candidate. Obtain these measurements from the target world before planning.

Each entry in `sites` has a unique `id`, origin-relative `dx,dz`, `mode` of `surface` or `underground`, and inclusive local `bounds:{minX,maxX,minZ,maxZ,minY,maxY}`. Supply local `entrance:{x,y,z}` and `exit:{x,y,z}` from the actual builder. Underground sites require `depth`. Optional limits include `range,step,maxRelief,maxWater,maxSupport,cover`. Rotation remains disabled until builders have been individually approved. The optional site `link` refers to an earlier site's ID using `from` and `kind` of `rail`, `walk`, or `tunnel`. Additional links can be listed in `links` with `from,to,kind`.

Routes accept `width`, `maxCut,maxFill,maxSupport,cover`, and an explicit `bridge:true` with bounded `maxSpan,maxPier` where a supported bridge is approved. The planner considers a bounded set of orthogonal detours. It records each route column and its assembly type. A failed corridor needs an alternative surveyed alignment or an individual design decision.

The planner does not yet provide a complete authored 28-site input, bridge builders, or conversion to the existing installation functions. It does not establish that a player or cart can traverse a proposed route. The Crossroads return loop and finale remain controlled by their existing builders.

`node tools/inventory-envelopes.cjs` produces draft bounds for all 28 builders from the static geometry replay. Conditional placements, external entrances, routes and unsupported commands require manual inspection. These bounds are not approved construction envelopes.

For a stopped, saved Java/Paper world, `node tools/export-terrain.cjs <world> <minX> <maxX> <minZ> <maxZ> <minY> <maxY>` writes a terrain object to standard output. It reads region files without modifying them. The exporter omits unsaved chunks and unknown surface blocks, and marks underground gaps conservatively. The bearing is the lowest continuously solid Y measured from the surface. Trees are treated as cover. Existing player construction can resemble natural blocks, so a survey cannot certify a protected area. Supply explicit reserves and inspect the resulting plan. Export only the bounded area needed for a review.
