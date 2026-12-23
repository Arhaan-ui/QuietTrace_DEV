# Site 03 — North Cut Halt | Oak and Iron

**Owner-approved final build, GenMC revision 8.**

[Open the actual saved GenMC design](https://genmc.app/build/65775a28-e59d-4d59-a5e6-f70e8757a962). The owner approved this revision as final after the trackside screen removal and window-lintel correction.

## Composition and references

The three supplied references showed an economical continuous canopy with a copper finish, open-sided platform and evenly spaced supports, restrained edge railings and distinct walking surfaces, and a small ticket service counter. The design uses a five-bay timber lean-to canopy with paired timber brackets, a glazed ticket and signal nook at the west end, sandstone safety edges, benches, stored supplies, a brake walk, iron railing, and an intentional east buffer. Weathered and oxidized copper, scattered mossy/cracked masonry and slight grass growth at the edges express disuse. The track, walking lanes and controls remain visually clear.

## Dimensions and interfaces

- Display volume: 36 × 10 × 27 blocks, 3,091 non-air blocks. Display terrain is included; its dirt substrate is not an approved placement prescription.
- GenMC origin (23,3,15) corresponds to station local origin (0,0,0). Export bounds x=-21..14, y=-2..7, z=-13..13; reserved stage-6 plan bounds x=-21..14, z=-14..14.
- Ticket nook x=-20..-14, z=-8..-3, with oak door at (-17,0,-3) and (-17,1,-3), facing south. Field room floor at y=-1; main track and platform pavement support at y=0. Left window and right service aperture have a continuous timber lintel at y=2.
- Existing west walking apron (-13,0,0) is a trail interface. Release lever (-12,2,0), board (-11,1,0), detector (0,1,0), buffer (12,1,0), bell (11,1,-2), detector lamp (1,1,1), signal lever (-18,1,-5), signal lamp (-15,1,-5). The track is east-west with 23 blocks at y=1,z=0. The original walking network has four trail edges: stage 4 Field Cabin, stage 5 Four Marks Ring, stage 7 Signal Tower and stage 13 Listening Place. Their respective ports are (0,18), (0,18), (0,18), (0,30), with all four meeting the station's (-13,0) port. World coordinates remain adaptive.
- No intersite or underground rail has been added to the design. The eastern stop is explicitly a buffer.

## Exact palette

Counts and approximate percentages are based on all 3,091 exported cells (including the presentation terrain). Block states are preserved in the JSON/function/schematic.

| Minecraft block ID | Count | Share |
| --- | ---: | ---: |
| `minecraft:dirt` | 868 | 28.08% |
| `minecraft:stone_bricks` | 565 | 18.28% |
| `minecraft:grass_block` | 354 | 11.45% |
| `minecraft:stripped_oak_log` | 266 | 8.61% |
| `minecraft:waxed_weathered_cut_copper` | 172 | 5.56% |
| `minecraft:polished_blackstone_bricks` | 135 | 4.37% |
| `minecraft:oak_planks` | 127 | 4.11% |
| `minecraft:smooth_sandstone` | 86 | 2.78% |
| `minecraft:gravel` | 73 | 2.36% |
| `minecraft:polished_blackstone_slab` | 64 | 2.07% |
| `minecraft:waxed_oxidized_cut_copper` | 60 | 1.94% |
| `minecraft:short_grass` | 44 | 1.42% |
| `minecraft:polished_andesite` | 39 | 1.26% |
| `minecraft:coarse_dirt` | 35 | 1.13% |
| `minecraft:mossy_stone_bricks` | 33 | 1.07% |
| `minecraft:oak_stairs` | 29 | 0.94% |
| `minecraft:iron_bars` | 25 | 0.81% |
| `minecraft:cracked_stone_bricks` | 21 | 0.68% |
| `minecraft:rail` | 17 | 0.55% |
| `minecraft:glass` | 14 | 0.45% |
| `minecraft:lantern` | 10 | 0.32% |
| `minecraft:barrel` | 7 | 0.23% |
| `minecraft:iron_chain` | 7 | 0.23% |
| `minecraft:cracked_polished_blackstone_bricks` | 6 | 0.19% |
| `minecraft:powered_rail` | 5 | 0.16% |
| `minecraft:polished_blackstone_brick_wall` | 4 | 0.13% |
| `minecraft:redstone_wire` | 3 | 0.10% |
| `minecraft:fern` | 3 | 0.10% |
| `minecraft:oak_door` | 2 | 0.06% |
| `minecraft:lever` | 2 | 0.06% |
| `minecraft:redstone_lamp` | 2 | 0.06% |
| `minecraft:polished_deepslate` | 2 | 0.06% |
| `minecraft:dark_oak_sign` | 2 | 0.06% |
| `minecraft:gold_block` | 1 | 0.03% |
| `minecraft:yellow_terracotta` | 1 | 0.03% |
| `minecraft:cartography_table` | 1 | 0.03% |
| `minecraft:detector_rail` | 1 | 0.03% |
| `minecraft:chiseled_deepslate` | 1 | 0.03% |
| `minecraft:bell` | 1 | 0.03% |
| `minecraft:dark_oak_wall_sign` | 1 | 0.03% |
| `minecraft:cauldron` | 1 | 0.03% |
| `minecraft:composter` | 1 | 0.03% |

## Visual inspection

Final revision 8 was rendered directly by GenMC in daylight. Reviewed front, rear, left, right, top/roof and elevated perspective; visitor ticket nook, staff side; west approach, west departure, boarding and track, east buffer and recovery, and standing-height under-canopy platform. Rendered view coordinates refer to the GenMC origin above. The earlier design corrections included seat/armrest support, counter sill and removal of the disconnected trackside dark-oak door screen. Revision 8 changes exactly seven cells from revision 6: two glass window blocks at local x=-19,-18,y=1,z=-3 and five continuous stripped-oak lintel blocks at x=-19..-15,y=2,z=-3. All 23 rail states remain unchanged. The latest visitor and staff views show the glass seated at the sill, clear service opening and accessible door. The roof rows, dark fascia and bracket joins were inspected in the final elevations and standing view. Images are shown in the GenMC studio and conversation; a saved Minecraft-client view is still pending.

## Export and technical verification

- [JSON](north-cut-halt-review-r8.json), [Java function](north-cut-halt-review-r8.mcfunction), [Sponge schematic](north-cut-halt-review-r8.schem). All three are present, non-empty and separately named. The decoded schematic and function export agree exactly with all 3,091 JSON block states; [verification and SHA-256 hashes](verification-r8.json). Revision 5 and 6 exports are retained as rollback copies.
- Source inspection: `data/quiet_trace/function/geography/campaign/generated/site/6.mcfunction` defines adaptive surface bounds and the west port; `generated/network_edges.mcfunction` defines the four trail links. `sites/station/arrival.mcfunction` specifies the supported apron and reserved air. `sites/station/build.mcfunction`, `generated/construct/6.mcfunction` and construct parts still implement the previous geometry.
- The existing source has a station door event at (-5,1,-1), of dark oak, in `events/site/door.mcfunction` and the associated presence condition. The reviewed design removes this disconnected trackside door and uses the ticket-room oak door. A site-local compatibility update is required after visual review to preserve the original event.
- The existing stage-6 preparation fills and clears rectangular slices of the reserved envelope (for example `generated/prepare_part/6_0.mcfunction` and `6_1.mcfunction`); clearing extends above the candidate canopy and below the intended foundation. Stage-6 `build/foundation/extend_surface.mcfunction` includes an additional broad fill between y=-15 and -12. Those operations do not demonstrate exact-footprint clearance or natural stepped support for this new design. They require site-local replacement, bounded terrain checks, and dry uneven-grade verification before final integration.
- The previous Opening Camp, Records House, Field Cabin and Four Marks Ring exports were checked against their existing SHA-256 manifests: all twelve files match. Their geometry has not been modified in this review. The existing standalone terrain and integration limitations remain recorded in the prior review packets.

| Required completion condition | Result |
| --- | --- |
| Visual review, corrected GenMC design | Rendered and inspected. Owner approval pending. |
| Export exists and matches all formats | PASS, 3,091 matching states. |
| Rail run and anchor geometry | PASS in candidate export; actual cart and detector operation pending. |
| Walking apron and canonical trail edges | Present in source and candidate; runtime continuity pending. |
| Authoritative generator, final build order and surviving functional anchors | PENDING; previous builder and fixed door event require site-local integration. |
| Disposable Paper 26.3 dry/uneven terrain, controlled obstruction and outside protection | PENDING for this candidate. |
| Cart release, detector crossing, buffer stop and west return | PENDING in Paper; no real player-ridden or automated runtime test claimed. |
| Candidate datapack and packaging checks | PENDING. |

Only architecture is presented for owner review. The final datapack and station site are not classified DONE.
