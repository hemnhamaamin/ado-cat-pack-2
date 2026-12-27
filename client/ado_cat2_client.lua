--[[
    ado_cat_pack_2 / client/ado_cat2_client.lua

    Helper layer for ado_cat_pack_2.  This file NEVER touches the player ped and
    never selects a random appearance.  It provides:

      * validates an ADO key and resolves its outfit index,
      * requests the cat model with a bounded timeout,
      * spawns networked cats visible to all players,
      * applies and syncs a resolved outfit index through the documented native,
      * reports what happened.

    Verified against public references (2026-12-27):
      * a_c_cat_01 = 0x573201B8        (community peds list)
      * _EQUIP_META_PED_OUTFIT_PRESET  0x77FF8D35EEC6BBC4
        void (Ped ped, int presetId, BOOL p2)   -- p2 = false for non-players
        client side, available since build 1207
        runtime name EquipMetaPedOutfitPreset (community guess; the hash form
        is the stable call).

    NOT VERIFIED: that a_c_cat_01 accepts outfit indices above its native
    preset range on build 1491, and that the model reacts without a
    variation-refresh.  See docs/BUILD.md and docs/TROUBLESHOOTING.md.
]]

AdoCat2 = AdoCat2 or {}

AdoCat2.DEFAULT_TIMEOUT_MS = 5000

local OUTFIT_PRESET_HASH = 0x77FF8D35EEC6BBC4
local RequestModelNative = 0x963D27A58DF860AC   -- RequestModel(hash)
local HasModelLoadedNative = 0x98A4EB5D89A0C952 -- HasModelLoaded(hash)
local SetModelAsNoLongerNeededNative = 0xE532F5D78798DAAB

--- Log with a consistent prefix.
function AdoCat2.Log(fmt, ...)
  print(("[ado_cat_pack_2] " .. fmt):format(...))
end

--- Resolve the numeric index for a key + mode, refusing to guess.
-- @return index or nil, reason
function AdoCat2.Resolve(key, mode)
  return AdoCat2.GetOutfitIndex(key, mode)
end

--- Request the cat model and wait for it, bounded by timeoutMs.
-- @return true if loaded, false + reason otherwise
function AdoCat2.RequestModel(timeoutMs)
  local hash = AdoCat2.MODEL_HASH
  timeoutMs = timeoutMs or AdoCat2.DEFAULT_TIMEOUT_MS
  if Citizen.InvokeNative(HasModelLoadedNative, hash) then return true end
  if not Citizen.InvokeNative(RequestModelNative, hash) then
    return false, ("RequestModel failed for %s"):format(AdoCat2.MODEL_NAME)
  end
  local waited = 0
  while not Citizen.InvokeNative(HasModelLoadedNative, hash) do
    if waited >= timeoutMs then
      AdoCat2.Log("model %s not loaded after %d ms", AdoCat2.MODEL_NAME, waited)
      return false, ("timeout waiting for %s (%d ms)"):format(AdoCat2.MODEL_NAME, timeoutMs)
    end
    Citizen.Wait(50)
    waited = waited + 50
  end
  AdoCat2.Log("model %s loaded after %d ms", AdoCat2.MODEL_NAME, waited)
  return true
end

local APPEARANCE_STATE_KEY = "ado_cat2_appearance"

local function applyAppearanceLocal(ped, key, mode)
  if type(ped) ~= "number" or ped == 0 or not DoesEntityExist(ped) then
    return false, "invalid entity handle"
  end
  local entry, err = AdoCat2.Get(key)
  if not entry then return false, err end

  local model = GetEntityModel(ped)
  if model ~= entry.model_hash then
    return false, ("entity model 0x%08X is not %s (0x%08X)")
      :format(model, entry.model, entry.model_hash)
  end

  local index, ierr = AdoCat2.GetOutfitIndex(key, mode)
  if index == nil then return false, ierr end

  -- bounded readiness wait: a ped that is not ready silently drops the preset
  local waited = 0
  while not IsEntityVisible(ped) and waited < AdoCat2.DEFAULT_TIMEOUT_MS do
    Citizen.Wait(50)
    waited = waited + 50
  end

  Citizen.InvokeNative(OUTFIT_PRESET_HASH, ped, index, false)
  Citizen.Wait(0)

  AdoCat2.Log("applied %s -> outfit %d on entity %d (mode %s)",
    key, index, ped, tostring(mode or AdoCat2.mode))
  return true
end

--- Apply an appearance to a specific cat entity and replicate it for networked peds.
-- @param ped   entity handle that must already be a cat
-- @param key   ADO appearance key
-- @param mode  "standalone" | "combined" (defaults to AdoCat2.mode)
-- @return true | false, reason
function AdoCat2.ApplyAppearance(ped, key, mode)
  local ok, err = applyAppearanceLocal(ped, key, mode)
  if not ok then return false, err end

  -- Replicate to other players via State Bags when the entity is networked.
  if NetworkGetEntityIsNetworked and NetworkGetEntityIsNetworked(ped) and Entity then
    pcall(function()
      Entity(ped).state:set(APPEARANCE_STATE_KEY, {
        key = key,
        mode = mode or AdoCat2.mode,
      }, true)
    end)
  end

  return true
end

-- Sync outfit appearance to remote clients and players streaming back into range.
if AddStateBagChangeHandler then
  AddStateBagChangeHandler(APPEARANCE_STATE_KEY, nil, function(bagName, _, value)
    if type(value) ~= "table" or type(value.key) ~= "string" then return end
    if not GetEntityFromStateBagName then return end
    local ped = GetEntityFromStateBagName(bagName)
    if not ped or ped == 0 then return end

    Citizen.CreateThread(function()
      local waited = 0
      while not DoesEntityExist(ped) and waited < AdoCat2.DEFAULT_TIMEOUT_MS do
        Citizen.Wait(50)
        waited = waited + 50
      end
      if DoesEntityExist(ped) and GetEntityModel(ped) == AdoCat2.MODEL_HASH then
        applyAppearanceLocal(ped, value.key, value.mode)
      end
    end)
  end)
end

--- Refresh the variation after an outfit change, if the build supports it.
-- Kept separate because it is the step most likely to differ per build.
function AdoCat2.RefreshVariation(ped)
  if not DoesEntityExist(ped) then return false end
  -- 0xCC8CA97235D746C4 = _REQUEST_PED_VARIATION / variation refresh candidate.
  -- Wrapped in pcall so a missing native on an older build cannot break the
  -- resource - it is optional polish, not a requirement.
  pcall(function() Citizen.InvokeNative(0xCC8CA97235D746C4, ped, true) end)
  return true
end

--- Release the model reference acquired by RequestModel.
function AdoCat2.ReleaseModel()
  pcall(function()
    Citizen.InvokeNative(SetModelAsNoLongerNeededNative, AdoCat2.MODEL_HASH)
  end)
end

local function coordsOf(ent)
  local a, b, c = GetEntityCoords(ent)
  if type(a) == "number" then return a, b, c end
  if a then return a.x, a.y, a.z end
  return 0.0, 0.0, 0.0
end

local function defaultSpawnTransform()
  local playerPed = PlayerPedId()
  local x, y, z = coordsOf(playerPed)
  local h = GetEntityHeading(playerPed)
  local rad = math.rad(h)
  local px = x - math.sin(rad) * 2.0
  local py = y + math.cos(rad) * 2.0
  local found, gz = GetGroundZFor_3dCoord(px, py, z + 1.0, false)
  return px, py, (found and gz or z), (h + 180.0) % 360.0
end

local function createNetworkedCat(x, y, z, heading)
  local hash = AdoCat2.MODEL_HASH
  local attempts = {
    function() return CreatePed(hash, x, y, z, heading, true, true, false, false) end,
    function() return CreatePed(hash, x, y, z, heading, true, true, false) end,
    function() return CreatePed(hash, x, y, z, heading, true, true) end,
  }
  for _, fn in ipairs(attempts) do
    local ok, ped = pcall(fn)
    if ok and type(ped) == "number" and ped ~= 0 then
      return ped
    end
  end
  return nil
end

--- Spawn a networked cat visible to all players.
-- If key is nil, spawns a vanilla a_c_cat_01. If key is provided, validates
-- the outfit index before spawning and replicates the coat via State Bags.
-- @param key      optional ADO appearance key
-- @param x,y,z    optional spawn coordinates (defaults to 2m in front of player)
-- @param heading  optional heading (defaults to facing the player)
-- @param mode     optional "standalone" | "combined"
-- @return ped handle or nil, reason
function AdoCat2.SpawnCat(key, x, y, z, heading, mode)
  if key ~= nil then
    local idx, err = AdoCat2.GetOutfitIndex(key, mode)
    if idx == nil then return nil, err end
  end

  local loaded, lerr = AdoCat2.RequestModel(AdoCat2.DEFAULT_TIMEOUT_MS)
  if not loaded then return nil, lerr end

  if type(x) ~= "number" or type(y) ~= "number" or type(z) ~= "number" then
    local dx, dy, dz, dh = defaultSpawnTransform()
    x, y, z = dx, dy, dz
    if type(heading) ~= "number" then heading = dh end
  elseif type(heading) ~= "number" then
    heading = 0.0
  end

  local ped = createNetworkedCat(x, y, z, heading)
  AdoCat2.ReleaseModel()
  if not ped then
    return nil, ("CreatePed failed for %s"):format(AdoCat2.MODEL_NAME)
  end

  SetEntityAsMissionEntity(ped, true, true)
  PlaceObjectOnGroundProperly(ped)

  if key ~= nil then
    local ok, aerr = AdoCat2.ApplyAppearance(ped, key, mode)
    if not ok then
      DeleteEntity(ped)
      return nil, aerr
    end
  end

  AdoCat2.Log("spawned networked cat entity %d (key=%s)", ped, tostring(key or "vanilla"))
  return ped, nil
end

-- ---------------------------------------------------------------------------
-- exports for menus / spawners / server scripts
-- ---------------------------------------------------------------------------
exports("GetAppearances", function() return AdoCat2.APPEARANCES end)
exports("GetKeys", function() return AdoCat2.Keys() end)
exports("GetOutfitIndex", function(key, mode) return AdoCat2.GetOutfitIndex(key, mode) end)
exports("ApplyAppearance", function(ped, key, mode)
  return AdoCat2.ApplyAppearance(ped, key, mode)
end)
exports("SpawnCat", function(key, x, y, z, heading, mode)
  return AdoCat2.SpawnCat(key, x, y, z, heading, mode)
end)

-- ---------------------------------------------------------------------------
-- built-in client commands (no devtools resource required)
-- ---------------------------------------------------------------------------
local spawnedCats = {}

local function notifyChat(msg, isErr)
  if TriggerEvent then
    TriggerEvent("chat:addMessage", {
      args = { isErr and "^1[ado_cat_pack_2]^7" or "^5[ado_cat_pack_2]^7", msg }
    })
  end
  AdoCat2.Log("%s", msg)
end

if RegisterCommand then
  RegisterCommand("spawncat", function(_, args)
    local key = args and args[1] and tostring(args[1]):lower() or nil
    local ped, err = AdoCat2.SpawnCat(key)
    if not ped then
      notifyChat(err or "failed to spawn cat", true)
      return
    end
    spawnedCats[ped] = true
    notifyChat(("spawned networked cat (entity %d, %s)")
      :format(ped, key or "vanilla a_c_cat_01"), false)
  end, false)

  RegisterCommand("clearcats", function()
    local removed = 0
    for ped in pairs(spawnedCats) do
      if DoesEntityExist(ped) then
        if NetworkRequestControlOfEntity then
          NetworkRequestControlOfEntity(ped)
        end
        SetEntityAsMissionEntity(ped, false, true)
        DeleteEntity(ped)
        removed = removed + 1
      end
    end
    spawnedCats = {}
    notifyChat(("cleared %d cat(s)"):format(removed), false)
  end, false)
end

if AddEventHandler then
  AddEventHandler("onResourceStop", function(name)
    if name ~= GetCurrentResourceName() then return end
    for ped in pairs(spawnedCats) do
      if DoesEntityExist(ped) then
        SetEntityAsMissionEntity(ped, false, true)
        DeleteEntity(ped)
      end
    end
    spawnedCats = {}
  end)
end

Citizen.CreateThread(function()
  Citizen.Wait(500)
  local n = AdoCat2.CountResolved(AdoCat2.mode)
  AdoCat2.Log("v%s ready - model %s (0x%08X, hash %s), mode %s, %d/%d indices resolved",
    AdoCat2.VERSION, AdoCat2.MODEL_NAME, AdoCat2.MODEL_HASH,
    AdoCat2.MODEL_HASH_STATUS, tostring(AdoCat2.mode), n, #AdoCat2.APPEARANCES)
  if n < #AdoCat2.APPEARANCES then
    AdoCat2.Log("appearance selection is INERT until the outfit indices are decoded "
      .. "from the compiled metadata (see docs/BUILD.md, step 5)")
  end
end)
