# PREVIEWS — what these images are, and what they are not

All images in `source/previews/` are **source renders**: the authored coat
atlases, fur masks and prop materials sampled on a procedural preview body by
`source/tools/render_previews.py` (a small numpy z-buffer renderer).

They are **not** live RedM captures, not exported game assets and not a claim
about in-game appearance. Every labelled image says so on its own bottom bar;
the `_clean` variants carry no burned-in graphics so you can compose your own
sheets with the external label key below.

## Why they exist

The shipping cat is Rockstar's `a_c_cat_01` skeleton, which we may not extract
(`stream/BUILD_BLOCKER.md`). Until the streamed binaries exist, these renders
are the only way to judge:

* that the six coats are distinguishable before any label is read,
* that each pair is recognisably the same cat at two hair lengths,
* that the markings survive on a moving-looking volume,
* that the three props read at cat scale.

## Files

| File | Content | Label |
| --- | --- | --- |
| `ado_lineup_short.png` | six short coats, reference order, chest height | labelled |
| `ado_lineup_fluffy.png` | the same six in fluffy fur | labelled |
| `ado_lineup_short_clean.png` | short lineup, no graphics | clean |
| `ado_lineup_fluffy_clean.png` | fluffy lineup, no graphics | clean |
| `ado_pairs_color.png` | six rows: short (left) / fluffy (right) | labelled |
| `ado_pairs_color_clean.png` | the same, no graphics | clean |
| `ado_pairs_grayscale.png` | six rows in grayscale — volume only | labelled |
| `ado_pairs_grayscale_clean.png` | grayscale, no graphics | clean |
| `ado_coat_card_<coat>.png` | four swatches + short/fluffy pair + atlas thumb | labelled |
| `ado_props.png` | bowl, post, bed at cat-height three-quarter view | labelled |

## External label key (for the clean images)

* `ado_lineup_short_clean.png` / `ado_lineup_fluffy_clean.png` — left to right:
  1 Salt and Pepper · 2 Bengal · 3 Cinnamon · 4 Ghost Black · 5 Dilute Calico ·
  6 Tuxedo. Fur length is in the filename.
* `ado_pairs_color_clean.png` / `ado_pairs_grayscale_clean.png` — six rows in
  the same coat order; within a row, **left = short, right = fluffy**.
* `ado_props.png` — left to right: feeding bowl, scratching post, pet bed.

## Honest limits

The preview body is an approximation built for this purpose: correct adult-cat
proportions (≈25 cm shoulder height, 30 cm torso, hocks clear of the floor, a
clean gap between the forelegs), but it is not the game rig. It cannot show
gait, deformation, LOD switching, fur cards or shader behaviour. The fluffy
variants approximate hair volume with a normal-direction shell offset driven by
the real length channel — enough to compare silhouettes, **not** a
representation of the in-engine grooming.

Use `docs/TEST_PLAN.md` for the judgements that need the build.
