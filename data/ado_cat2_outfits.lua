--[[
    ado_cat_pack_2 / data/ado_cat2_outfits.lua
    ------------------------------------------------------------------------
    THE AUTHORITATIVE APPEARANCE TABLE for ado_cat_pack_2.

    Order is the reference front-row order and must not be reshuffled:
        Salt and Pepper, Bengal, Cinnamon, Ghost Black, Dilute Calico, Tuxedo
    each as (short, fluffy).

    OUTFIT INDICES ARE NOT INVENTED HERE.
    `index_standalone` and `index_combined` are filled in only from the
    compiled metadata of the finished pack.  Until that metadata is decoded
    they stay nil and `index_status` says so.  A nil index is a hard stop for
    the selector - it refuses to guess, because a wrong index silently puts
    the wrong cat in the world.

    Model hash 0x573201B8 is joaat("a_c_cat_01"), computed offline with the
    standard RDR/GTA joaat function.  It is *derived*, not observed on a live
    build; verify it once on b1491 before trusting it in a production script.
]]

AdoCat2 = AdoCat2 or {}

AdoCat2.VERSION = "2.0.0"
AdoCat2.MODEL_NAME = "a_c_cat_01"
AdoCat2.MODEL_HASH = 0x573201B8          -- joaat("a_c_cat_01") - derived offline
AdoCat2.MODEL_HASH_STATUS = "derived"     -- "derived" | "observed"

-- Installation modes the pack supports.
--   standalone : this resource owns the cat outfit metadata by itself
--   combined   : used together with Cat Pack 1 v1.0.2 (a separate merged
--                metadata build; never start both packs' metadata at once)
AdoCat2.MODES = { "standalone", "combined" }

--[[ Appearance entry fields
      key               ADO selection key (stable; used by commands and menus)
      name              readable name, English
      name_pt           readable name, Portuguese
      coat              coat card id
      fur               "short" | "fluffy"
      model             target ped model
      model_hash        model hash
      index_standalone  numeric outfit index in the standalone build, or nil
      index_combined    numeric outfit index in the combined build, or nil
      index_status      "decoded" | "observed" | "pending-metadata"
      assets            supporting stream assets for the appearance
--]]
AdoCat2.APPEARANCES = {
  {
    key = "salt_short", name = "Salt and Pepper (Short)", name_pt = "Sal e Pimenta (Curto)",
    coat = "salt", fur = "short", model = AdoCat2.MODEL_NAME, model_hash = AdoCat2.MODEL_HASH,
    index_standalone = nil, index_combined = nil, index_status = "pending-metadata",
    assets = {
      albedo = "ado_cat2_salt_ab", normal = "ado_cat2_salt_n", packed_ma = "ado_cat2_salt_ma",
      fur = "ado_cat2_salt_short_fur", iris = "ado_cat2_salt_iris", cornea = "ado_cat2_salt_cornea",
    },
  },
  {
    key = "salt_fluffy", name = "Salt and Pepper (Fluffy)", name_pt = "Sal e Pimenta (Fofo)",
    coat = "salt", fur = "fluffy", model = AdoCat2.MODEL_NAME, model_hash = AdoCat2.MODEL_HASH,
    index_standalone = nil, index_combined = nil, index_status = "pending-metadata",
    assets = {
      albedo = "ado_cat2_salt_ab", normal = "ado_cat2_salt_n", packed_ma = "ado_cat2_salt_ma",
      fur = "ado_cat2_salt_fluffy_fur", iris = "ado_cat2_salt_iris", cornea = "ado_cat2_salt_cornea",
    },
  },
  {
    key = "bengal_short", name = "Bengal (Short)", name_pt = "Bengal (Curto)",
    coat = "bengal", fur = "short", model = AdoCat2.MODEL_NAME, model_hash = AdoCat2.MODEL_HASH,
    index_standalone = nil, index_combined = nil, index_status = "pending-metadata",
    assets = {
      albedo = "ado_cat2_bengal_ab", normal = "ado_cat2_bengal_n", packed_ma = "ado_cat2_bengal_ma",
      fur = "ado_cat2_bengal_short_fur", iris = "ado_cat2_bengal_iris", cornea = "ado_cat2_bengal_cornea",
    },
  },
  {
    key = "bengal_fluffy", name = "Bengal (Fluffy)", name_pt = "Bengal (Fofo)",
    coat = "bengal", fur = "fluffy", model = AdoCat2.MODEL_NAME, model_hash = AdoCat2.MODEL_HASH,
    index_standalone = nil, index_combined = nil, index_status = "pending-metadata",
    assets = {
      albedo = "ado_cat2_bengal_ab", normal = "ado_cat2_bengal_n", packed_ma = "ado_cat2_bengal_ma",
      fur = "ado_cat2_bengal_fluffy_fur", iris = "ado_cat2_bengal_iris", cornea = "ado_cat2_bengal_cornea",
    },
  },
  {
    key = "cinnamon_short", name = "Cinnamon (Short)", name_pt = "Canela (Curto)",
    coat = "cinnamon", fur = "short", model = AdoCat2.MODEL_NAME, model_hash = AdoCat2.MODEL_HASH,
    index_standalone = nil, index_combined = nil, index_status = "pending-metadata",
    assets = {
      albedo = "ado_cat2_cinnamon_ab", normal = "ado_cat2_cinnamon_n", packed_ma = "ado_cat2_cinnamon_ma",
      fur = "ado_cat2_cinnamon_short_fur", iris = "ado_cat2_cinnamon_iris", cornea = "ado_cat2_cinnamon_cornea",
    },
  },
  {
    key = "cinnamon_fluffy", name = "Cinnamon (Fluffy)", name_pt = "Canela (Fofo)",
    coat = "cinnamon", fur = "fluffy", model = AdoCat2.MODEL_NAME, model_hash = AdoCat2.MODEL_HASH,
    index_standalone = nil, index_combined = nil, index_status = "pending-metadata",
    assets = {
      albedo = "ado_cat2_cinnamon_ab", normal = "ado_cat2_cinnamon_n", packed_ma = "ado_cat2_cinnamon_ma",
      fur = "ado_cat2_cinnamon_fluffy_fur", iris = "ado_cat2_cinnamon_iris", cornea = "ado_cat2_cinnamon_cornea",
    },
  },
  {
    key = "ghost_short", name = "Ghost Black (Short)", name_pt = "Preto Fantasma (Curto)",
    coat = "ghost", fur = "short", model = AdoCat2.MODEL_NAME, model_hash = AdoCat2.MODEL_HASH,
    index_standalone = nil, index_combined = nil, index_status = "pending-metadata",
    assets = {
      albedo = "ado_cat2_ghost_ab", normal = "ado_cat2_ghost_n", packed_ma = "ado_cat2_ghost_ma",
      fur = "ado_cat2_ghost_short_fur", iris = "ado_cat2_ghost_iris", cornea = "ado_cat2_ghost_cornea",
    },
  },
  {
    key = "ghost_fluffy", name = "Ghost Black (Fluffy)", name_pt = "Preto Fantasma (Fofo)",
    coat = "ghost", fur = "fluffy", model = AdoCat2.MODEL_NAME, model_hash = AdoCat2.MODEL_HASH,
    index_standalone = nil, index_combined = nil, index_status = "pending-metadata",
    assets = {
      albedo = "ado_cat2_ghost_ab", normal = "ado_cat2_ghost_n", packed_ma = "ado_cat2_ghost_ma",
      fur = "ado_cat2_ghost_fluffy_fur", iris = "ado_cat2_ghost_iris", cornea = "ado_cat2_ghost_cornea",
    },
  },
  {
    key = "calico_short", name = "Dilute Calico (Short)", name_pt = "Cálice Diluído (Curto)",
    coat = "calico", fur = "short", model = AdoCat2.MODEL_NAME, model_hash = AdoCat2.MODEL_HASH,
    index_standalone = nil, index_combined = nil, index_status = "pending-metadata",
    assets = {
      albedo = "ado_cat2_calico_ab", normal = "ado_cat2_calico_n", packed_ma = "ado_cat2_calico_ma",
      fur = "ado_cat2_calico_short_fur", iris = "ado_cat2_calico_iris", cornea = "ado_cat2_calico_cornea",
    },
  },
  {
    key = "calico_fluffy", name = "Dilute Calico (Fluffy)", name_pt = "Cálice Diluído (Fofo)",
    coat = "calico", fur = "fluffy", model = AdoCat2.MODEL_NAME, model_hash = AdoCat2.MODEL_HASH,
    index_standalone = nil, index_combined = nil, index_status = "pending-metadata",
    assets = {
      albedo = "ado_cat2_calico_ab", normal = "ado_cat2_calico_n", packed_ma = "ado_cat2_calico_ma",
      fur = "ado_cat2_calico_fluffy_fur", iris = "ado_cat2_calico_iris", cornea = "ado_cat2_calico_cornea",
    },
  },
  {
    key = "tuxedo_short", name = "Tuxedo (Short)", name_pt = "Fraque (Curto)",
    coat = "tuxedo", fur = "short", model = AdoCat2.MODEL_NAME, model_hash = AdoCat2.MODEL_HASH,
    index_standalone = nil, index_combined = nil, index_status = "pending-metadata",
    assets = {
      albedo = "ado_cat2_tuxedo_ab", normal = "ado_cat2_tuxedo_n", packed_ma = "ado_cat2_tuxedo_ma",
      fur = "ado_cat2_tuxedo_short_fur", iris = "ado_cat2_tuxedo_iris", cornea = "ado_cat2_tuxedo_cornea",
    },
  },
  {
    key = "tuxedo_fluffy", name = "Tuxedo (Fluffy)", name_pt = "Fraque (Fofo)",
    coat = "tuxedo", fur = "fluffy", model = AdoCat2.MODEL_NAME, model_hash = AdoCat2.MODEL_HASH,
    index_standalone = nil, index_combined = nil, index_status = "pending-metadata",
    assets = {
      albedo = "ado_cat2_tuxedo_ab", normal = "ado_cat2_tuxedo_n", packed_ma = "ado_cat2_tuxedo_ma",
      fur = "ado_cat2_tuxedo_fluffy_fur", iris = "ado_cat2_tuxedo_iris", cornea = "ado_cat2_tuxedo_cornea",
    },
  },
}

-- The three decorative props.  Registered as independent rigid archetypes;
-- they never require a pet script and never drive animal behaviour.
AdoCat2.PROPS = {
  { key = "bowl", archetype = "ado_cat2_bowl", name = "Feeding bowl", name_pt = "Tigela de comida",
    ydr = "ado_cat2_bowl.ydr", ytd = "ado_cat2_bowl.ytd", ytyp = "ado_cat2_props.ytyp",
    albedo = "ado_cat2_bowl_ab", normal = "ado_cat2_bowl_nm", packed_ma = "ado_cat2_bowl_ma",
    common_mb = "ado_cat2_bowl_mb", size_cm = { 18.0, 18.0, 5.0 } },
  { key = "post", archetype = "ado_cat2_post", name = "Scratching post", name_pt = "Poste de arranhar",
    ydr = "ado_cat2_post.ydr", ytd = "ado_cat2_post.ytd", ytyp = "ado_cat2_props.ytyp",
    albedo = "ado_cat2_post_ab", normal = "ado_cat2_post_nm", packed_ma = "ado_cat2_post_ma",
    common_mb = "ado_cat2_post_mb", size_cm = { 36.0, 36.0, 58.0 } },
  { key = "bed", archetype = "ado_cat2_bed", name = "Pet bed", name_pt = "Cama de animal",
    ydr = "ado_cat2_bed.ydr", ytd = "ado_cat2_bed.ytd", ytyp = "ado_cat2_props.ytyp",
    albedo = "ado_cat2_bed_ab", normal = "ado_cat2_bed_nm", packed_ma = "ado_cat2_bed_ma",
    common_mb = "ado_cat2_bed_mb", size_cm = { 56.0, 43.0, 11.0 } },
}

-- Active installation mode.  Set by config before the scripts load.
AdoCat2.mode = AdoCat2.mode or "standalone"

local by_key = {}
for _, a in ipairs(AdoCat2.APPEARANCES) do by_key[a.key] = a end

--- Look up one appearance by ADO key.
-- @return entry table or nil, reason string
function AdoCat2.Get(key)
  if type(key) ~= "string" then return nil, "key must be a string" end
  local a = by_key[key]
  if not a then return nil, ("unknown appearance key '%s'"):format(key) end
  return a, nil
end

--- Resolve the numeric outfit index for a mode.
-- @return index (number) or nil, reason string
function AdoCat2.GetOutfitIndex(key, mode)
  local a, err = AdoCat2.Get(key)
  if not a then return nil, err end
  mode = mode or AdoCat2.mode
  if mode == "standalone" then
    if a.index_standalone == nil then
      return nil, ("appearance '%s' has no verified standalone outfit index "
        .. "(status: %s). Decode it from the compiled metadata first - see docs/BUILD.md")
        :format(key, tostring(a.index_status))
    end
    return a.index_standalone, nil
  elseif mode == "combined" then
    if a.index_combined == nil then
      return nil, ("appearance '%s' has no verified combined outfit index "
        .. "(status: %s). Build and decode the combined metadata first - see docs/COEXISTENCE.md")
        :format(key, tostring(a.index_status))
    end
    return a.index_combined, nil
  end
  return nil, ("unknown installation mode '%s'"):format(tostring(mode))
end

--- Ordered key list, reference front-row order (short, then fluffy per coat).
function AdoCat2.Keys()
  local out = {}
  for _, a in ipairs(AdoCat2.APPEARANCES) do out[#out + 1] = a.key end
  return out
end

--- Keys of one fur length, in coat order - the lineup order.
function AdoCat2.KeysForLength(length)
  local out = {}
  for _, a in ipairs(AdoCat2.APPEARANCES) do
    if a.fur == length then out[#out + 1] = a.key end
  end
  return out
end

--- The two keys of one coat: short, fluffy.
function AdoCat2.Pair(coat)
  local out = {}
  for _, a in ipairs(AdoCat2.APPEARANCES) do
    if a.coat == coat then out[#out + 1] = a.key end
  end
  return out
end

--- Count of appearances whose index is resolved for a mode (should reach 12).
function AdoCat2.CountResolved(mode)
  local n = 0
  for _, a in ipairs(AdoCat2.APPEARANCES) do
    local i = (mode == "combined") and a.index_combined or a.index_standalone
    if i ~= nil then n = n + 1 end
  end
  return n
end

return AdoCat2
