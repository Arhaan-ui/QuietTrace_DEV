# Signal Tower — Ashen Relay (revision 7)

Status: owner approved and final for the architecture stage. GenMC build ID `8c103253-a4c6-4955-9049-743187afed37`.

The tower has ten ascending flights, eleven furnished levels including the ground room and raised relay gallery, five vertically articulated exterior tiers, four tapered pinnacles and an angular roof. The exported geometry occupies 21 × 67 × 26 blocks (including the annex and approach). The 5,275 blocks agree exactly between JSON, schematic and function exports. See `verification-r7.json` for the exact 52-block palette, counts, checksums and sizes.

## Integration

- Local export origin is (18,3,18); authored local occupied range is X −7..13, Y −1..65, Z −7..18. Stage 7 uses its existing reserved X −14..14, Z −14..19 bounds and walking port (0,18).
- `sites/tower/check_fit`, `prepare_campaign`, `prepare_footprint`, `construct`, `geometry` and `verify_geometry` handle the source-backed geometry. `tools/generate-signal-tower.cjs` derives the construction and bounded preparation from the export. The stage-7 prepare/construct/audit dispatches target these functions.
- Terrain checks measure real ground under every footprint column and adjacent perimeter samples. Unsupported shallow gaps are backfilled in the exact footprint; terrain beyond it is preserved. Edge tolerance is one block and internal tolerance is two; wet or excessively uneven candidate sites reject before construction. The existing port and route geography are retained.
- The two original journal containers, existing weather-room door and two original guidance texts are preserved. Relay button local (0,41,1) and bulbs (−1,41,0)/(1,41,0) now occupy the raised summit. `runtime/tick` detects the raised key and calls the original story function with a +24-block vertical offset.

## Verification

- GenMC exterior perspective, front, rear, sides and roof, plus cutaway/interior views were rendered and inspected. Eleven walkability checks passed in GenMC.
- `node tests/tower_stair_route.cjs`, `node tests/tower_wayfinding.cjs`, `node tests/geometry.cjs tower` passed.
- Paper 26.3 build 277 disposable flat-world test, level footprint at (0,70,0), uneven and obstructed footprint at (80,70,0): both preparation and construction succeeded; selected geometry verification found zero block-ID mismatches initially and after settling. An internal depression, raised ground, and spruce obstruction were checked; a buried external gold sentinel survived. Both original book contents were present. The translated original relay interaction lit both bulbs and set progression flag #v4 to 1. The full console-derived evidence appears in `paper-26.3-checks.log`.
- In-game visual player walkthrough, real player button activation, multiplayer, and full campaign installation/packaging remain pending. No release-ready claim is made.
