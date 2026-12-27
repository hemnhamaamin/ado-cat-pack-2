# ado_cat_pack_2

Twelve selectable appearances for the vanilla domestic cat ped (`a_c_cat_01`):
six coats, each in a **short** and a **fluffy** version, plus three independent
decorative props.

* Target: **RedM build 1491**
* Model: `a_c_cat_01` — hash `0x573201B8`
* Outfit native: `_EQUIP_META_PED_OUTFIT_PRESET` `0x77FF8D35EEC6BBC4`,
  client side, `void(Ped ped, int presetId, BOOL p2)`, `p2 = false`
* Start line: **`ensure ado_cat_pack_2`**
* Framework: none required. No VORP, no inventory, no shop, no dependency.

---

## 1. Read this first: what state the build is in

This package is **honestly split into two halves**.

**Complete and verified offline**

| Delivered | Detail |
| --- | --- |
| Coat texture set | 6 coat albedo atlases (2048²), normals, packed maps, 6 iris + cornea maps, all block-compressed to BC1/BC3 DDS with full mip chains — 54 files, 34.26 MiB, round-trip PSNR 38.2–52.4 dB on the colour maps |
| Fur control set | 12 maps (one per appearance), R coverage / G length / B clumping, 512² BC1 |
| Two fur lengths | genuinely different data, not a scaled body: separate coverage/length/clump masks plus the authored long-hair regions (cheek, throat, lower chest, flank, hind legs, tail) |
| Prop geometry | `ado_cat2_bowl`, `ado_cat2_post`, `ado_cat2_bed` — original meshes, real UVs, real bounds, ground pivot at z = 0, simple collision profiles |
| Prop materials | four-map sets per prop incl. a 4×4 `_mb` whose block payload is byte-identical to the rigid-prop profile (`0F 00 10 00 AA AA AA AA`) |
| Selection layer | authoritative appearance table, refusal paths, exports, prompt-free menu integration |
| Test helper | separate resource, permission gated, 50/50 offline assertions pass |
| Reports | `checks/outfits.csv`, `checks/rig_materials.csv`, `checks/stream_files.csv`, `checks/inspection.log`, `checks/lua_tests.log` |

**Blocked — and why**

The twelve looks are **not selectable yet**, because the RDR3 binaries that
carry them do not exist in this build. Two things are missing and neither can
be manufactured here:

1. the authorised base `a_c_cat_01` drawable (skeleton, bind pose, inverse bind
   matrices, weight palette) — needed to build *skinned* cat components, and
   explicitly not something we may extract;
2. an RDR3 exporter (CodeWalker / Sollumz-class, Windows) plus the base ped
   metadata — needed to compile `.ydd`, `.ytd`, `.ymt`, `.ytyp`.

The community ped list reports **3 presets (0–2)** for `a_c_cat_01`. Adding
twelve more therefore means shipping an *extended ped outfit metadata* for that
model, not appending rows to a list. See `stream/BUILD_BLOCKER.md` for the exact
remaining dependency and `docs/BUILD.md` for the six-step finish.

Nothing is faked to cover the gap: the table ships with `index_standalone` and
`index_combined` **empty**, and the selector refuses to spawn rather than
guessing. `/adocat list` says so out loud.

---

## Stream files: eight built, two that need your game

`stream/` is **not empty any more**. Compiled here, without the game:

| File | Size | What |
| --- | --- | --- |
| `ado_cat2_cat.ytd` | 4.94 MB | all 42 cat textures (albedo 2048², normals, packed maps, iris BC3, cornea, 12 fur maps) |
| `ado_cat2_bowl.ytd` / `_post.ytd` / `_bed.ytd` | 149–295 kB | the three prop material sets |
| `ado_cat2_bowl.ydr` / `_post.ydr` / `_bed.ydr` | 18–80 kB | the three prop meshes, 1 065 / 2 480 / 4 416 triangles |
| `ado_cat2_props.ytyp` | 3 kB | three archetypes (`ado_cat2_bowl/_post/_bed`), bounding boxes from the `.ydr` headers, wired with `DLC_ITYP_REQUEST` |

They are real `RSC8` containers (drawables v162, dictionaries v2), each read
back and compared with what was written. Check any time with
`python3 source/tools/check_stream_files.py --dir ado_cat_pack_2/stream`.

Still missing, and each for a concrete reason:

* `a_c_cat_01.ydd` — the twelve variations must be skinned to the game's own
  skeleton, which only exists in your installation;
* `peds.ymt` (or `ado_cat2_cat.ymt`) — RDR2 metadata is written against a
  vanilla template, and only your `peds.ymt` describes the cat's presets 0–2.

The `.ytyp` is why it says eight: it ships as raw XML, the form RedM parses
directly. If a build does not register the archetypes, resave it from
CodeWalker's RDR2 YTYP editor — three items, nothing to retype. The props carry
no collision, so they are decorative.

`stream/MAKING_THE_STREAM.md` is the hour-long finish: CodeWalker on Windows,
two steps, no modelling and no painting. The outfit indices are not typed in by
hand either — `decode_ymt.py` prints the evidence out of the metadata dump and
takes the confirmed mapping, `apply_indices.py` fills both tables, and
`finalize_stream.py` activates `PED_METADATA_FILE` only once that is done.
`stream/stream_manifest.csv` lists every file, what it must hold and where it
comes from.

## 2. Installation

```
resources/
  ado_cat_pack_2/          <- production resource
  ado_cat_pack_2_devtools/ <- optional test helper, NOT part of production
```

`server.cfg`:

```
ensure ado_cat_pack_2
```

That is the whole standalone install. The resource loads, the appearance table
is available to scripts, and the client helper is ready.

Optional test helper (admins only, remove when finished):

```
ensure ado_cat_pack_2_devtools
add_ace group.admin adocat.admin allow
```

Do **not** start `ado_cat_pack_2_devtools` on a live server for players.

### Combined install (Cat Pack 1 v1.0.2)

Different procedure, and it is **not tested** here — the first pack is not
installed in this environment. Read `docs/COEXISTENCE.md` before starting
anything twice. Short version: exactly one resource may own the cat ped
metadata; you start the merged build, never both.

---

## 3. The twelve appearances

| # | Key | Display name | Coat | Fur |
| --- | --- | --- | --- | --- |
| 1 | `salt_short` | Salt and Pepper (Short) | Salt and Pepper | short |
| 2 | `salt_fluffy` | Salt and Pepper (Fluffy) | Salt and Pepper | fluffy |
| 3 | `bengal_short` | Bengal (Short) | Bengal | short |
| 4 | `bengal_fluffy` | Bengal (Fluffy) | Bengal | fluffy |
| 5 | `cinnamon_short` | Cinnamon (Short) | Cinnamon | short |
| 6 | `cinnamon_fluffy` | Cinnamon (Fluffy) | Cinnamon | fluffy |
| 7 | `ghost_short` | Ghost Black (Short) | Ghost Black | short |
| 8 | `ghost_fluffy` | Ghost Black (Fluffy) | Ghost Black | fluffy |
| 9 | `calico_short` | Dilute Calico (Short) | Dilute Calico | short |
| 10 | `calico_fluffy` | Dilute Calico (Fluffy) | Dilute Calico | fluffy |
| 11 | `tuxedo_short` | Tuxedo (Short) | Tuxedo | short |
| 12 | `tuxedo_fluffy` | Tuxedo (Fluffy) | Tuxedo | fluffy |

Numeric outfit indices: **unresolved in both modes** (see §1). The order above
is the reference front-row order and must be preserved by any menu.

Portuguese names: `docs/OUTFITS_PT.md`. English lookup table with asset
bindings and evidence columns: `docs/OUTFITS_EN.md`.

---

## 4. Selecting an appearance

### From a menu / spawner / script

```lua
-- client side, on an existing cat entity
local ok, err = exports.ado_cat_pack_2:ApplyAppearance(catEntity, "bengal_fluffy")
if not ok then print("ado_cat_pack_2:", err) end
```

The export validates in this order and stops at the first failure:

1. entity exists and is a number,
2. key resolves to a known appearance,
3. the entity's model really is `a_c_cat_01` (`0x573201B8`),
4. a numeric outfit index is resolved for the active mode,
5. the entity is visible/ready within a bounded timeout.

It never touches the player ped, never picks the nearest cat and never
randomises after a choice.

Read-only helpers:

```lua
exports.ado_cat_pack_2:GetKeys()                       -- 12 keys, reference order
exports.ado_cat_pack_2:GetAppearances()                -- full table
exports.ado_cat_pack_2:GetOutfitIndex("ghost_short")   -- index or nil, reason
```

### From the test helper

```
/adocat list                  keys + verified mapping state
/adocat show bengal_short     spawn or update one cat by key
/adocat show bengal_fluffy    same animal switches to the fluffy variant
/adocat lineup short          six short coats, reference order
/adocat lineup fluffy         six fluffy coats
/adocat pair ghost            both Ghost Black lengths side by side
/adocat props                 place the three props once
/adocat clear                 remove only this tester's entities
```

Today `/adocat show`, `lineup` and `pair` **refuse** with a printed reason
because no index is verified. That is the designed behaviour, not a fault.

---

## 5. Fur: what actually makes short and fluffy different

Both lengths share one skeleton, one face, one set of markings and the same
contact points. The difference is authored, not scaled:

| Channel | Short | Fluffy |
| --- | --- | --- |
| coverage (R) | 0.52–0.72, face/ears/paws masked down | 0.60–0.95 scaled by a per-region volume budget |
| length (G) | 0.10–0.20 | 0.16–1.00 — chest and tail 1.0, flank 0.66, face 0.16 |
| clumping (B) | 0.18–0.34 | 0.55–0.90 |
| long-hair regions | none | cheek corners, throat, lower chest, flank, backs of hind legs, tail |

The flank skirt is deliberately damped at the hip (`0.55·(1-t)` falloff past
t = 0.62) so long hair stays out of the swinging hind leg. Markings live in the
albedo, not in the fur mask, so hair tips can soften an edge but can never move
a patch. Albedo is *shared* between the two lengths because the UV island and
the binding agree — that is the only sharing in the set.

---

## 6. Resource layout

```
ado_cat_pack_2/
  fxmanifest.lua
  data/ado_cat2_outfits.lua        authoritative table (shared_script)
  data/ado_cat2_outfits.json       machine-readable mirror
  data/ado_cat2_presets.json       per-mode index slots (all null = unresolved)
  client/ado_cat2_client.lua       validation + apply, no side effects
  stream/                          RDR3 binaries - see BUILD_BLOCKER.md
  export_inputs/                   DDS + meshes ready for the Windows export
  docs/                            install, removal, troubleshooting, build, coexistence
  README_EN.md  README_PT.md
```

`export_inputs/` is not a game stream and must not be added to `stream/`: it is
the finished compressed texture set and authored geometry that the metadata
build consumes.

---

## 7. Removal and restoration

1. `stop ado_cat_pack_2` (and `stop ado_cat_pack_2_devtools`).
2. Delete the two folders.
3. Remove the `ensure` lines and the `adocat.admin` ace.
4. Nothing else is modified: the pack never edits `a_c_cat_01`, never touches
   Cat Pack 1 or any accessory collection, and writes no persistent data.

After removal the base game has exactly the cat presets it had before —
**3 presets for `a_c_cat_01`**, unchanged. Verify with a fresh `/adocat list`
from a backup of the tester if you want a before/after record.

---

## 8. Offline verification actually run

See `checks/inspection.log`, `checks/lua_tests.log` and the tables in
`checks/`. Summary of what these checks *prove*:

* every shipped DDS re-opened, header parsed, mip count and per-level block
  payload size checked, zero trailing bytes;
* every DDS decoded again and compared to its source PNG (38.2–52.4 dB on
  the 51 non-constant maps; the constant 4×4 profile block reproduces
exactly), including the BC3 iris maps, whose colour and alpha planes are
  both measured;
* `_mb` payload byte-compared against the rigid-prop profile;
* all four Lua files parsed with a real Lua 5.5 interpreter;
* 50 behavioural assertions: refusal paths, wrong-model rejection, model
  timeout, native arguments `(ped, presetId, false)`, spawn reuse, cleanup that
  leaves the player ped alone, combined mode *not* inheriting standalone
  indices;
* prop bounds, ground contact (min z = 0) and degenerate-triangle counts.

What these checks cannot prove: anything that needs the game. Animation,
deformation, client rendering, streaming, LOD switching, live outfit selection
and coexistence are all marked **PENDING LIVE** in `docs/TEST_PLAN.md` with an
unticked checklist to run on 1491.

---

## 9. Credits and authorisation

Coat art, masks, iris/cornea maps, prop meshes, prop materials, scripts and
documentation in this package are original work created for ADO from written
descriptions and owner-supplied reference images. No Rockstar file is
extracted, re-exported or redistributed; no text from any screenshot is baked
into any asset. Public technical references used: the community ped list
(`a_c_cat_01 = 0x573201B8`, preset count) and the RDR3 native reference for
`0x77FF8D35EEC6BBC4`. Validate both against build 1491 before production use.
