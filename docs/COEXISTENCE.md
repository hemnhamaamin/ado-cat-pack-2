# COEXISTENCE with Cat Pack 1 v1.0.2

**Status of the combined mode in this build: PENDING — not tested, not built.**

Cat Pack 1 v1.0.2 is not installed in the environment where this package was
produced, so nothing here claims a successful combined run. This document is
the procedure, the decision points, and the exact failure modes to look for.

## 1. The question that decides everything

Both packs want to add selectable outfits to the **same** ped model,
`a_c_cat_01` (`0x573201B8`). Outfit selection goes through one table of presets
(`_EQUIP_META_PED_OUTFIT_PRESET`, `0x77FF8D35EEC6BBC4`).

Ask this first, and answer it from the installed files — not from a folder name:

> Does Cat Pack 1 v1.0.2 ship its own cat outfit metadata for `a_c_cat_01`, or
> only streamed components plus textures that hang off the vanilla presets?

* **Metadata owner = yes** → the two resources own the same definition. They
  **cannot** simply be started together. Go to §3 (combined build).
* **Metadata owner = no** → the first pack only adds assets; this pack's
  metadata is the sole owner. Then the two are compatible, and the only real
  risk is asset-name collision and preset indices in the first pack's menus.
  Go to §4.

## 2. How to determine the owner

```bash
# what does the first pack actually contain?
find resources/<cat_pack_1_folder> -type f \( -name '*.ymt' -o -name '*.meta' -o -name '*.dat' \)
grep -rn "data_file" resources/<cat_pack_1_folder>/fxmanifest.lua
grep -rn "0x573201B8\|a_c_cat_01" resources/<cat_pack_1_folder>/
```

Record the version string from its `fxmanifest.lua` **before** declaring
anything compatible. The community dataset reports `a_c_cat_01` has **3** native
presets; if the first pack's file claims more, it owns (or extends) the
metadata and §3 applies.

## 3. Combined build (both packs add presets)

Never start two metadata owners at once. Resource start order does **not** merge
outfit lists — whoever loads last wins, and the loser's presets vanish.

1. Take both packs' *authorised, editable* metadata sources (yours and the
   first pack's, if its licence permits editing — check it, do not assume).
2. Produce **one** merged metadata artifact:
   * all pre-existing presets stay at their original indices, unchanged;
   * the twelve new appearances follow, in the reference order
     (`salt_short … tuxedo_fluffy`);
   * no index is renumbered, so every existing menu keeps working.
3. Decode the merged artifact and write the twelve real indices into
   `index_combined` in `data/ado_cat2_outfits.lua`, plus the matching slots in
   `data/ado_cat2_presets.json`.
4. Set the mode before the scripts load:

   ```lua
   -- config, executed before ado_cat_pack_2 loads
   AdoCat2 = AdoCat2 or {}
   AdoCat2.mode = "combined"
   ```

5. Start **one** entry point only:

   ```
   ensure <merged metadata resource>      # owns the cat outfit table
   ensure ado_cat_pack_2                  # selectors, exports, tester
   # do NOT ensure <cat_pack_1 metadata resource>
   ```

   If the merged artifact lives inside the first pack's resource, then this
   pack's `fxmanifest.lua` metadata line must stay commented out.

## 4. Side-by-side (first pack adds no metadata)

Both may start. Rules that keep the first pack's cats exactly as they were:

* this pack must not renumber or re-map any existing preset;
* catalog the first pack's asset names and ensure no `ado_cat2_*` name collides;
* if the first pack's menu lists presets by number, verify those numbers still
  resolve to the same cats after installing this one — that is the
  before/after check in `docs/TEST_PLAN.md`;
* keep `index_combined` empty; the sstandalone indices are already correct, so
  `AdoCat2.mode` stays `"standalone"`.

## 5. What is *not* claimed

* No combined test was run. A screenshot from one machine would not be
  evidence anyway; the combined check needs the first pack installed, both
  packs' metadata decoded, and a second client to confirm what actually
  streams.
* This package ships **no** file from another creator. Do not merge the first
  pack into this ZIP to "make it work" — that is redistribution, and it also
  breaks the rule that independent clients must not need someone else's paid
  assets.

## 6. Exact evidence the combined test must produce

| Evidence | How |
| --- | --- |
| First pack's version string | from its `fxmanifest.lua` |
| Metadata owner (yes/no) | from §2 commands |
| Pre-existing preset list | decoded before installing this pack |
| Merged preset list | decoded after the combined build |
| Index diff | must be *only* the twelve appended rows |
| Second-client confirmation | a networked spawn seen by another player |
| Old presets still correct | one cat per old preset, checked visually |

Until all six rows exist, both documents and the CSVs say **PENDING LIVE**.
