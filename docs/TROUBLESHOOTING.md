# TROUBLESHOOTING

Every entry lists the symptom, the *actual* cause and the fix. Do not skip to a
fix without confirming the cause — most "the cat looks wrong" reports turn out
to be an unresolved index.

## `/adocat show bengal_short` prints "cannot show … pending-metadata"

**Cause:** correct behaviour. No outfit index has been decoded, so the selector
refuses instead of guessing and spitting out the wrong cat.
**Fix:** build the metadata and decode the indices — `docs/BUILD.md` steps 4–5.
No amount of restarting changes this.

## `/adocat show <key>` prints "not permitted"

**Cause:** the ace is missing. The helper is admin-gated on purpose.
**Fix:** `add_ace group.admin adocat.admin allow` and reconnect (aces are
evaluated per session). For a throwaway local box only, the server console can
run `adocat_allow_all true`.

## The pack prints `0/12 indices resolved` after I installed the metadata

**Cause:** the metadata binary is in `stream/` but the data-file line is still
commented out in `fxmanifest.lua`, so the game never loads the outfit table.
**Fix:** confirm the correct data-file type on build 1491, then enable:

```lua
data_file 'PED_METADATA_FILE' 'ado_cat2_cat.ymt'
```

Then decode the compiled `.ymt` and write the real numbers into
`data/ado_cat2_outfits.lua`. The count only moves when the *numbers* exist, not
when the file does.

## The cat spawns but stays the vanilla appearance

Possible causes, in order of likelihood:

1. the index belongs to a different preset order than the table assumes —
   decode again and compare key-by-key;
2. the entity was still streaming when the preset was applied — the helper
   waits for visibility with a bounded timeout; check the console for
   `not loaded after … ms`;
3. a variation refresh is needed on your build — `AdoCat2.RefreshVariation(ped)`
   exists for exactly this and is a no-op if the native is missing;
4. two resources own the outfit metadata and the other one won — see
   `docs/COEXISTENCE.md` §3.

## Two cats appear when I run `/adocat show` twice

**Cause:** the second call was more than 3 m from the first cat, so the reuse
search did not find it.
**Fix:** stand still and re-run, or `/adocat clear` first. Spacing is
deliberate: reuse within 3 m, otherwise a new animal.

## `/adocat props` reports "Missing archetypes"

**Cause:** the `.ydr`/`.ytyp` prop binaries are not in this build
(`stream/BUILD_BLOCKER.md`). The helper reports the missing names rather than
silently placing nothing.
**Fix:** export the three props from `export_inputs/meshes/` and stream them.

## A prop sits above the floor or floats

**Cause:** the exporter moved the pivot, or the placement code added a height
offset.
**Fix:** every prop is authored with its pivot at the centre of the ground
footprint and min z = 0 (verified: bowl 0.000, post 0.000, bed 0.000). Place
with `PlaceObjectOnGroundProperly`, do not add a manual z offset.

## The bed lifts the cat off the cushion

**Cause:** a mesh-accurate collision was used instead of the flat profile.
**Fix:** use the authored collision boxes from `props_manifest.json`; the bed
profile is deliberately flat (`half = [0.280, 0.215, 0.030]`).

## Fur looks like a smooth plastic shell

**Cause:** the fur control map is not bound, or only the albedo is being
sampled. The short and fluffy difference lives in `_fur` (R coverage, G length,
B clumping) plus the geometry, **not** in the albedo.
**Fix:** check the binding order — `_fur` R/G/B must reach the material, and
the hair system must use length, not object scale.

## Fluffy cat is bigger overall instead of furrier

**Cause:** the body was scaled, or an opaque shell was duplicated.
**Fix:** the two lengths share skeleton, face, markings and contact points. If
the muzzle, eye lines, bib boundary or socks shift between lengths, the change
was applied to the wrong layer. Re-export from the fur mask.

## Long flank hair clips through the hind leg

**Cause:** the fur length map was raised in the hip region.
**Fix:** the flank length is intentionally damped past t = 0.62
(`0.55·(1−t)`); keep that damping when editing the mask.

## Eyes look like painted bulbs at night

**Cause:** an emissive term was added to the iris or cornea.
**Fix:** the cornea map is roughness only, albedo carries no highlight, and no
self-illumination is authored anywhere. Remove the emissive multiplier; the
highlight comes from the light source.

## Ghost Black looks flat grey, or the pattern is invisible in the sun

**Cause:** contrast was raised in the wrong direction. The coat is authored
*close to its local base value* (bars within ~12% of the base), so it reads
subtly in shade and resolves under raking light. If it is grey, midtones were
crushed; if invisible, the marking layer was lost in the mip chain.
**Fix:** compare a fixed exposure in shade and sunlight; check the 1024 normal
and the albedo mip chain, not just the 2048 source.

## Textures show seams or fringes

**Cause:** too little gutter between atlas islands, or the atlas was re-laid
without re-running the dilate pass.
**Fix:** re-run `make_coats.py` (10 px bleed) and `compress_textures.py`; keep
≥ 8 px between islands after re-projecting onto the base UVs.

## `/adocat` is not a command

**Cause:** the devtools resource is not started, or failed to load because
`ado_cat_pack_2` was not started first (it uses `@ado_cat_pack_2/...`).
**Fix:** start order: `ado_cat_pack_2` then `ado_cat_pack_2_devtools`.

## What to include in a bug report

Preset key, outfit index, resource versions, time of day, nearby entities, the
exact repro steps, and the verbatim client/server error. Without the index and
the versions the report cannot be checked.
