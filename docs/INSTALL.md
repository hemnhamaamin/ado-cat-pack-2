# INSTALL

## Standalone (no other cat pack)

1. Copy the folder so the path is exactly:

   ```
   resources/ado_cat_pack_2/fxmanifest.lua
   ```

   The folder name matters: the start line and the devtools dependency both
   reference `ado_cat_pack_2`.

2. Add to `server.cfg`:

   ```
   ensure ado_cat_pack_2
   ```

3. Restart the server (or `restart ado_cat_pack_2` on a running one).

4. Check the console. You should see exactly one line from the pack, like:

   ```
   [ado_cat_pack_2] v2.0.0 ready - model a_c_cat_01 (0x573201B8, hash derived),
   mode standalone, 0/12 indices resolved
   [ado_cat_pack_2] appearance selection is INERT until the outfit indices are
   decoded from the compiled metadata (see docs/BUILD.md, step 5)
   ```

   `0/12` is expected in this build — see `stream/BUILD_BLOCKER.md`. Once the
   metadata exists and the indices are decoded it reads `12/12`.

## Optional test helper

```
ensure ado_cat_pack_2_devtools
add_ace group.admin adocat.admin allow
```

The helper must load **after** `ado_cat_pack_2`. It is deliberately not part of
the production start path; remove the line when testing is finished.

## Combined with Cat Pack 1 v1.0.2

Read `docs/COEXISTENCE.md` first. Two rules:

* exactly one resource owns the cat outfit metadata;
* start order does not merge outfit lists — a merged artifact is required.

## Requirements

* RedM server on build 1491 (the owner's target build).
* No framework, database, inventory, shop or economy resource.
* Clients need only the streamed assets of this pack; nobody needs another
  creator's paid assets to see these cats.

## Files that must not be moved

| Path | Why |
| --- | --- |
| `data/ado_cat2_outfits.lua` | declared as `shared_scripts`; the devtools read it too |
| `client/ado_cat2_client.lua` | registers the exports used by menus |
| `stream/` | auto-scanned by the server; any binary placed here is streamed |

`export_inputs/` may be moved or deleted after the metadata build: it is not
read at runtime.
