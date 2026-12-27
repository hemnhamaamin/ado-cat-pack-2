# LIVE TEST PLAN — RedM build 1491

Nothing below has been run against a game. Offline evidence is in `checks/`;
this is the list the owner runs. **Leave a box unticked unless you actually
performed it.**

Record for every failure: preset key, outfit ID, resource versions, time of day,
nearby entities, exact repro steps, verbatim client/server error.

## A. Baseline

[ ] Record the original cat presets and the metadata preset count for
    `a_c_cat_01` **before** starting anything (expected: 3, indices 0–2).
[ ] Save a sample of naturally spawned ambient cats (position, time, look) for
    the after-comparison.

## B. Standalone start

[ ] Start `ensure ado_cat_pack_2` with no other cat pack installed.
[ ] Console shows `v2.0.0 ready … mode standalone`.
[ ] No metadata, texture, rig, model or streaming errors in the log.
[ ] With the metadata built and indices decoded, the line reads `12/12`.

## C. The twelve appearances

[ ] `salt_short` — marble pattern, pale front legs, black shoulder saddle.
[ ] `salt_fluffy` — same cat, fuller cheek/chest/tail, same markings.
[ ] `bengal_short` — open sepia rosettes with gold channels between them.
[ ] `bengal_fluffy` — rosette centres still open, golden neck feathered.
[ ] `cinnamon_short` — white chin, broad bib, two low socks, no tabby stripes.
[ ] `cinnamon_fluffy` — bib is the most voluminous part of the silhouette.
[ ] `ghost_short` — near-black in shade, smoke bars appear in raking light.
[ ] `ghost_fluffy` — dark core under the ruff, no grey halo.
[ ] `calico_short` — asymmetric grey cap, cream chest, pale apricot islands.
[ ] `calico_fluffy` — soft white collar, full grey plume.
[ ] `tuxedo_short` — one clear shield bib, four short white socks, dark tail.
[ ] `tuxedo_fluffy` — fuller white fan, bib still comes to a point.
[ ] No crash, no default fallback, no invisible or partly missing body.

## D. Pair comparison

[ ] Each coat, short vs fluffy side by side, identical pose and camera.
[ ] Hair volume is obvious at cheek, chest and tail.
[ ] Muzzle, eye lines, bib boundaries, shoulder patches and all four socks are
    in the same place in both lengths.
[ ] Remove colour (grayscale screenshot) and repeat: the difference must still
    read as fur, not as a bigger animal.

## E. Motion and deformation

[ ] Walk, trot, run, turn both ways, sit, lie down, stand up.
[ ] Head turn, blink, ear turn, tail sweep (where the rig provides them).
[ ] Low head position at the bowl; shoulder passing over a planted forepaw;
    ruff compressing while sitting.
[ ] No sliding feet, frozen tail, T-pose, detached fur cards, stretched
    whiskers, holes, muzzle clipping, patches swimming across the skin.
[ ] Long flank hair does not enter the swinging hind leg.
[ ] Both coat lengths, not just one.

## F. Lighting

[ ] Noon, overcast shade, warm interior lamp, night point light.
[ ] Both black coats compared at a **fixed exposure**.
[ ] Both high-contrast black-and-white coats compared with each other.
[ ] The palest coat (Dilute Calico) keeps detail instead of blowing out.
[ ] Eyes keep their identity in the dark and are not luminous.

## G. LOD and distance

[ ] Approach and retreat through every LOD transition: 0.5 m, 2 m, 5 m, 12 m,
    30 m, 80 m.
[ ] Record the measured switch distances.
[ ] No hair flicker, no muzzle collapse, no disappearing fur, no popping.
[ ] Eye alignment, ear tips, tail, bib, socks and primary patches survive the
    lowest LOD.

## H. Props

[ ] Place bowl, post and bed on a flat surface.
[ ] Scale reads correctly against an adult cat; no clipping; base on the floor.
[ ] Collision is sane; the bed does not lift the animal.
[ ] `/adocat clear` removes exactly the three props.

## I. Switching and persistence

[ ] On one cat: short → fluffy → another coat → back to the original.
[ ] Wait for the appearance to settle before capturing anything.
[ ] `clear`, respawn, then stream out and back in — appearance persists.
[ ] Restart the test helper; still correct.
[ ] Reconnect a client; still correct.

## J. Multiplayer (only if you can honestly do it)

[ ] Networked spawn seen identically by a **second client**.
[ ] Repeat after streaming away and back.
[ ] Repeat after an ownership change.
[ ] If the helper stays local-only, say so and test server-visible selection
    through a spawner instead. Local preview is not a multiplayer test.

## K. Regression and coexistence

[ ] Original cats and ambient appearances still look and behave as before.
[ ] Previously installed presets still resolve to their original cats.
[ ] Combined install (Cat Pack 1 v1.0.2) tested separately, using the six
    evidence rows in `docs/COEXISTENCE.md` §6.

## L. Cleanup

[ ] `/adocat clear` removes only this tester's entities.
[ ] `stop ado_cat_pack_2_devtools` then `stop ado_cat_pack_2`.
[ ] Unrelated animals remain intact; base cat presets unchanged.

---

## Delivery-mode status to report afterwards

| Mode | Status to fill in |
| --- | --- |
| Standalone — offline structural | PASS (see `checks/`) |
| Standalone — live selection | PENDING LIVE |
| Combined — build | PENDING (needs Cat Pack 1 v1.0.2) |
| Combined — live | PENDING LIVE |
