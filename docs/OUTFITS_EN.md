# OUTFIT LOOKUP — English

Model: `a_c_cat_01` · hash `0x573201B8` · hash source: **derived offline**
(joaat) and matching the community ped list entry. Status of the hash:
`derived`, not `observed` — confirm once on build 1491.

Outfit native: `_EQUIP_META_PED_OUTFIT_PRESET` `0x77FF8D35EEC6BBC4`,
client side, `void(Ped ped, int presetId, BOOL p2)`, `p2 = false`,
available since build 1207.

> **Indices are unresolved.** Both `index_standalone` and `index_combined` are
> intentionally blank. The community dataset reports 3 native presets (0–2) for
> `a_c_cat_01`; the twelve new presets only get numbers when the finished
> metadata is decoded. Any number you see quoted elsewhere for this pack is a
> guess. See `docs/BUILD.md` step 5.

## The twelve appearances (reference front-row order)

| Order | ADO key | Display name | Coat | Fur | Model | Hash | Index (standalone) | Index (combined) | Evidence |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | `salt_short` | Salt and Pepper (Short) | Salt and Pepper | short | `a_c_cat_01` | `0x573201B8` | *unresolved* | *unresolved* | pending-metadata |
| 2 | `salt_fluffy` | Salt and Pepper (Fluffy) | Salt and Pepper | fluffy | `a_c_cat_01` | `0x573201B8` | *unresolved* | *unresolved* | pending-metadata |
| 3 | `bengal_short` | Bengal (Short) | Bengal | short | `a_c_cat_01` | `0x573201B8` | *unresolved* | *unresolved* | pending-metadata |
| 4 | `bengal_fluffy` | Bengal (Fluffy) | Bengal | fluffy | `a_c_cat_01` | `0x573201B8` | *unresolved* | *unresolved* | pending-metadata |
| 5 | `cinnamon_short` | Cinnamon (Short) | Cinnamon | short | `a_c_cat_01` | `0x573201B8` | *unresolved* | *unresolved* | pending-metadata |
| 6 | `cinnamon_fluffy` | Cinnamon (Fluffy) | Cinnamon | fluffy | `a_c_cat_01` | `0x573201B8` | *unresolved* | *unresolved* | pending-metadata |
| 7 | `ghost_short` | Ghost Black (Short) | Ghost Black | short | `a_c_cat_01` | `0x573201B8` | *unresolved* | *unresolved* | pending-metadata |
| 8 | `ghost_fluffy` | Ghost Black (Fluffy) | Ghost Black | fluffy | `a_c_cat_01` | `0x573201B8` | *unresolved* | *unresolved* | pending-metadata |
| 9 | `calico_short` | Dilute Calico (Short) | Dilute Calico | short | `a_c_cat_01` | `0x573201B8` | *unresolved* | *unresolved* | pending-metadata |
| 10 | `calico_fluffy` | Dilute Calico (Fluffy) | Dilute Calico | fluffy | `a_c_cat_01` | `0x573201B8` | *unresolved* | *unresolved* | pending-metadata |
| 11 | `tuxedo_short` | Tuxedo (Short) | Tuxedo | short | `a_c_cat_01` | `0x573201B8` | *unresolved* | *unresolved* | pending-metadata |
| 12 | `tuxedo_fluffy` | Tuxedo (Fluffy) | Tuxedo | fluffy | `a_c_cat_01` | `0x573201B8` | *unresolved* | *unresolved* | pending-metadata |

## Supporting assets per appearance

Coat maps are shared by the two lengths of a coat (same UVs, same binding).
Only the fur control map differs.

| Coat | Albedo `_ab` | Normal `_n` | Packed `_ma` | Iris | Cornea | Fur map (short) | Fur map (fluffy) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Salt and Pepper | `ado_cat2_salt_ab` | `ado_cat2_salt_n` | `ado_cat2_salt_ma` | `ado_cat2_salt_iris` | `ado_cat2_salt_cornea` | `ado_cat2_salt_short_fur` | `ado_cat2_salt_fluffy_fur` |
| Bengal | `ado_cat2_bengal_ab` | `ado_cat2_bengal_n` | `ado_cat2_bengal_ma` | `ado_cat2_bengal_iris` | `ado_cat2_bengal_cornea` | `ado_cat2_bengal_short_fur` | `ado_cat2_bengal_fluffy_fur` |
| Cinnamon | `ado_cat2_cinnamon_ab` | `ado_cat2_cinnamon_n` | `ado_cat2_cinnamon_ma` | `ado_cat2_cinnamon_iris` | `ado_cat2_cinnamon_cornea` | `ado_cat2_cinnamon_short_fur` | `ado_cat2_cinnamon_fluffy_fur` |
| Ghost Black | `ado_cat2_ghost_ab` | `ado_cat2_ghost_n` | `ado_cat2_ghost_ma` | `ado_cat2_ghost_iris` | `ado_cat2_ghost_cornea` | `ado_cat2_ghost_short_fur` | `ado_cat2_ghost_fluffy_fur` |
| Dilute Calico | `ado_cat2_calico_ab` | `ado_cat2_calico_n` | `ado_cat2_calico_ma` | `ado_cat2_calico_iris` | `ado_cat2_calico_cornea` | `ado_cat2_calico_short_fur` | `ado_cat2_calico_fluffy_fur` |
| Tuxedo | `ado_cat2_tuxedo_ab` | `ado_cat2_tuxedo_n` | `ado_cat2_tuxedo_ma` | `ado_cat2_tuxedo_iris` | `ado_cat2_tuxedo_cornea` | `ado_cat2_tuxedo_short_fur` | `ado_cat2_tuxedo_fluffy_fur` |

## Props

| Prop | Archetype | Drawable | Texture dictionary | Archetype definition | Size |
| --- | --- | --- | --- | --- | --- |
| Feeding bowl | `ado_cat2_bowl` | `ado_cat2_bowl.ydr` | `ado_cat2_bowl.ytd` | `ado_cat2_props.ytyp` | 18 × 18 × 5 cm |
| Scratching post | `ado_cat2_post` | `ado_cat2_post.ydr` | `ado_cat2_post.ytd` | `ado_cat2_props.ytyp` | 36 × 36 × 58 cm |
| Pet bed | `ado_cat2_bed` | `ado_cat2_bed.ydr` | `ado_cat2_bed.ytd` | `ado_cat2_props.ytyp` | 56 × 43 × 11 cm |

The three props are independent placeables. No feeding, scratching or sleeping
gameplay is required or implied, and none of them affects outfit selection.

## Example selection

```lua
-- menu / spawner / script
local ped = <existing cat entity>
local ok, err = exports.ado_cat_pack_2:ApplyAppearance(ped, "bengal_fluffy")
assert(ok, err)

-- read the table
for _, key in ipairs(exports.ado_cat_pack_2:GetKeys()) do
  local index, reason = exports.ado_cat_pack_2:GetOutfitIndex(key)
  print(key, index or ("unresolved: " .. reason))
end
```
