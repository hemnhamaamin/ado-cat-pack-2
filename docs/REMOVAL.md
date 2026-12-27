# REMOVAL AND RESTORATION

Removal is complete and leaves nothing behind. This pack writes no database
rows, no JSON state, no player metadata and does not modify any base-game file.

## Steps

1. Stop the resources:

   ```
   stop ado_cat_pack_2_devtools
   stop ado_cat_pack_2
   ```

2. Delete the folders:

   ```
   resources/ado_cat_pack_2/
   resources/ado_cat_pack_2_devtools/
   ```

3. Remove the start lines from `server.cfg`:

   ```
   ensure ado_cat_pack_2
   ensure ado_cat_pack_2_devtools
   ```

4. Remove the ace if you added it:

   ```
   remove_ace group.admin adocat.admin
   ```

5. Restart the server.

## Restoring the original configuration

There is nothing to restore: the base game's cat is untouched. After removal,
`a_c_cat_01` has exactly the presets it shipped with (the community dataset
reports **3**, indices 0–2 — confirm on your build).

If you had a **combined** build with Cat Pack 1 v1.0.2:

1. stop both packs;
2. delete the merged metadata artifact you generated for the combined mode;
3. restore the first pack's own metadata file from your backup (this pack never
   ships or modifies it, so the original is wherever you left it);
4. set `AdoCat2.mode` back to `"standalone"` or delete the config that set it;
5. restart the first pack alone and confirm its presets resolve by decoding its
   metadata again — do not rely on "it looks right".

## Baseline record

Before removing, capture the evidence so the "after" can be compared:

```
/adocat list                      # keys + mapping state
```

and, for the base game, decode the cat metadata once and store the preset list.
The offline equivalent for this package is `checks/outfits.csv`
(all indices unresolved by design).

## What removal does NOT do

* It does not delete any file from Cat Pack 1 or from the accessory collection.
* It does not leave test animals behind: the helper deletes its own entities on
  `clear`, on resource stop and on player disconnect.
