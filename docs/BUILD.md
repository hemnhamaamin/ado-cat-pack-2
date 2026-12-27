# BUILD — finishing the RDR3 binaries

**Status:** four texture dictionaries, three prop drawables and the prop
archetype file are built and verified (see `stream/MAKING_THE_STREAM.md`).
What remains is the skinned cat drawable and the ped metadata, both of which
need files from your own installation. Everything that consumes them — the
index decoder, the table patcher, the manifest wiring — is shipped and tested.

This is the shortest path from this package to twelve selectable cats on a
RedM 1491 server. If you want the practical version instead of the detailed
one, `stream/MAKING_THE_STREAM.md` gives you route A (about an hour), route B
or route C, and the validator to run on the result. Steps 1–3 are ready to run now; step 4 needs the Windows
toolchain described in `stream/BUILD_BLOCKER.md`.

## 0. Naming and coordinate conventions

* Units: **metres**. Props are authored +Z up, +X forward (glTF convention).
  The exporter converts to RDR's axes; do not pre-rotate the meshes.
* Model: `a_c_cat_01` / `0x573201B8`.
* Textures: `ado_cat2_<coat>_<map>.dds` for coats, `ado_cat2_<key>_fur.dds` for
  fur control, `ado_cat2_<prop>_<ab|nm|ma|mb>.dds` for props.
* Appearance keys: `salt_short … tuxedo_fluffy`, in that order, always.
* Ads-side atlas: `source/authoring/atlas_layout.json` (2048², 16 islands).

## 1. Reproduce the art (any OS, Python 3.11+)

```bash
cd source/tools
pip install pillow numpy
python3 make_coats.py          # 6 coats + 12 fur masks + iris/cornea  (~50 s)
python3 make_props.py          # OBJ/MTL/glTF + props_manifest.json
python3 make_prop_textures.py  # four-map sets per prop
python3 compress_textures.py   # 54 DDS + textures_manifest.json
python3 render_previews.py     # preview sheets
python3 gen_data.py            # data/*.json + checks/*.csv
python3 test_lua.py            # 50 Lua assertions
python3 verify_release.py      # structural verification + ZIP audit
```

Every step is deterministic; re-running produces identical bytes.

## 2. Re-project the atlas onto the real UVs

The atlas layout in `atlas_layout.json` is our authored working space. Before
the `.ytd` build, remap it onto the UV islands of the authorised base
`a_c_cat_01` drawable:

1. export the base model's UV layout to an image at 2048² with island borders;
2. in the coat sources, move each island to the matching base island (the
   painters are island-agnostic — `coats.py` only ever sees `(island, s, t)`);
3. re-run `make_coats.py` and `compress_textures.py`;
4. mark the seams: keep ≥8 px gutter between islands (the current dilate pass
   already bleeds 10 px).

Because every coat is a pure function of `(island, s, t)`, this is a layout
change, not a repaint. The marking *design* cannot drift.

## 3. Build the texture dictionaries (Windows)

For each coat: one `.ytd` holding `_ab` (BC1 sRGB), `_n` (BC1 linear,
green-down), `_ma` (BC1 linear). Eyes: `_iris` (BC3, alpha = eye cutout) and
`_cornea` (BC1 linear roughness). Fur control: `_fur` (BC1 linear).

Bindings that must survive the build (verify in the finished `.ytd`, not in the
build log): albedo → colour, normal → normal with green-down, `_ma` R =
metalness / G = roughness / B = max(AO^0.8, 70/255), `_fur` R/G/B as authored,
iris alpha used for the eye opening, cornea roughness **not** emissive.

## 4. Build the cat components and metadata (Windows, blocked here)

1. open the authorised base `a_c_cat_01`; keep the skeleton hierarchy, bone
   order, bind pose and inverse bind matrices **exactly as received**;
2. duplicate the skinned component set per appearance — do not create a new
   skeleton per look, and do not re-fit weights;
3. author the fur material per coat: use the working fur implementation on the
   target pipeline (geometry-based or tapered cards), drive coverage/length/
   clump from `_fur`, and keep the long regions from the fur mask rather than
   scaling the body;
4. export twelve outfit presets into `ado_cat2_cat.ymt`. If the base metadata
   must be extended in place, keep the three existing presets (0–2) *first and
   unchanged*, and append the twelve in the reference order;
5. the props are **already exported**: `ado_cat2_{bowl,post,bed}.ydr`, their
   three `.ytd`, and `ado_cat2_props.ytyp` (three archetypes, raw XML, already
   wired in `fxmanifest.lua` through `DLC_ITYP_REQUEST`). If your build does
   not register the archetypes, resave that `.ytyp` from CodeWalker's RDR2 YTYP
   editor — nothing to retype;
6. place the two new binaries in `stream/`, then run
   `python3 source/tools/finalize_stream.py --write`. It enables
   `PED_METADATA_FILE` by itself, and only after the metadata passes the
   container check *and* the twelve indices are decoded (step 5). Confirm the
   data-file type string `PED_METADATA_FILE` on 1491 — a wrong type is a load
   error, not a warning.

## 5. Decode the indices — then and only then fill the table

The metadata has to exist before anything can be decoded. Once it does, dump it
to XML — either reader works, because both produce the same names and numbers:

```bash
openrage-cli xml stream/ado_cat2_cat.ymt > /tmp/peds_ymt.xml
# or: CodeWalker RDR2 -> open the .ymt -> XML -> save as .xml
```

**Step one: evidence.** This prints, for every one of the twelve appearances,
every place its name occurs and the integer fields beside it, and writes the
same table to `checks/ymt_candidates.txt`:

```bash
python3 source/tools/decode_ymt.py --dump /tmp/peds_ymt.xml
```

**Step two: confirm, then apply.** Pick one index per key from that evidence —
and only from that evidence — and hand it over explicitly:

```bash
# the values below are a placeholder pattern: read yours out of the evidence
M=salt_short=3,salt_fluffy=4,bengal_short=5,bengal_fluffy=6
M=$M,cinnamon_short=7,cinnamon_fluffy=8,ghost_short=9,ghost_fluffy=10
M=$M,calico_short=11,calico_fluffy=12,tuxedo_short=13,tuxedo_fluffy=14

python3 source/tools/decode_ymt.py --dump /tmp/peds_ymt.xml --map "$M" \
    --ymt ado_cat_pack_2/stream/ado_cat2_cat.ymt --apply
```

That single command:

* validates the table (twelve keys, no duplicates, nothing inside the vanilla
  range 0–2) and refuses to write if any rule is broken;
* records the `.ymt` sha256 and the dump sha256 as the evidence;
* writes `source/authoring/decoded_indices.json`;
* fills `index_standalone` / `index_status = "decoded"` in
  `data/ado_cat2_outfits.lua` via `apply_indices.py`;
* regenerates `data/ado_cat2_outfits.json`, `data/ado_cat2_presets.json` and
  `checks/outfits.csv`, so all four tables carry the same numbers.

Then finish and re-check:

```bash
python3 source/tools/finalize_stream.py --write   # adds PED_METADATA_FILE + DLC_ITYP_REQUEST
python3 source/tools/check_stream_files.py --dir ado_cat_pack_2/stream
python3 source/tools/test_lua.py                  # refusal tests invert to success tests
python3 source/tools/verify_release.py
```

`finalize_stream.py` is the only thing that should edit the data-file block in
`fxmanifest.lua`; it activates `PED_METADATA_FILE` only for a `.ymt` that passes
the container check *and* has a decoded record, so the committed manifest can
never reference metadata the pack cannot drive.

Do **not** derive indices from row order, screenshot order or an assumed
offset. The community ped list says `a_c_cat_01` ships three presets (0–2); it
is reasonable to *expect* a fresh set to start at 3, but that expectation is
arithmetic, not evidence, and hardcoding it is how the wrong cat ends up in the
world. `decode_ymt.py` has no mode that would let you.

## 6. Combined build with Cat Pack 1 v1.0.2

See `docs/COEXISTENCE.md`. The combined metadata is a **separate** artifact:
generate it from authorised editable inputs, decode it, and fill
`index_combined` only. Never let two resources own the same ped metadata, and
never assume start order merges the two lists.

## Rebuild inventory

| Script | Produces |
| --- | --- |
| `make_coats.py` | 6 albedo/normal/packed/iris/cornea + 12 fur masks |
| `make_props.py` | 3 meshes (OBJ/MTL/glTF) + bounds/collision manifest |
| `make_prop_textures.py` | 4 maps per prop (incl. profile `_mb`) |
| `compress_textures.py` | 54 DDS with mip chains |
| `render_previews.py` | preview sheets |
| `gen_data.py` | data tables + checks CSVs + inspection log (reads `decoded_indices.json`) |
| `test_lua.py` | Lua behavioural assertions |
| `verify_release.py` | independent verification + ZIP audit |
| `make_zip.py` | runtime and source archives |
| `make_drawable_xml.py` | OBJ → RDR2 drawable XML (the input `build_stream.py` compiles) |
| `build_stream.py` | drives `ado_build` to compile the `.ydr`/`.ytd` and verifies them |
| `make_ytyp.py` | `ado_cat2_props.ytyp` — three archetypes from the compiled `.ydr` bounds |
| `check_stream_files.py` | per-file RSC8 verdict, independent of the writer |
| `decode_ymt.py` | evidence scan of a `.ymt` dump + the confirmed index table |
| `apply_indices.py` | fills the Lua table and regenerates the derived tables |
| `finalize_stream.py` | stream check + the managed `data_file` block in `fxmanifest.lua` |
