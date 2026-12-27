# export_inputs

Inputs for the Windows metadata/asset build (docs/BUILD.md, steps 3-4). These
are **not** game streams: they do not belong in `stream/` and are not read at
runtime.

  textures/   the finished block-compressed DDS set (BC1/BC3, full mip chains)
  meshes/     the three authored props (OBJ/MTL/glTF, metres, +Z up, pivot on
              the floor) plus the manifests that carry bounds and collision

Every DDS here was re-opened and decoded during the build; the round-trip PSNR
and SHA-256 of each file are in ../checks/rig_materials.csv and in
textures_manifest.json next to this file.
