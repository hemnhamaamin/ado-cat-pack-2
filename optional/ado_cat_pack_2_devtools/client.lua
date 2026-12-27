--[[
    ado_cat_pack_2_devtools / client.lua

    Implements the requested tester interface:

        /adocat list                 valid keys + verified outfit mapping
        /adocat show <key>           spawn or update one test animal by key
        /adocat lineup <short|fluffy> arrange the six coats in reference order
        /adocat pair <coat>          both fur lengths of one coat together
        /adocat props                place the three test props once
        /adocat clear                remove only this tester's entities

    Behaviour contract
      * only entities created by this tester are ever touched,
      * an appearance is validated (key -> index -> model) before anything
        spawns; an unresolved index is a refusal with the reason printed,
      * every wait is bounded, and failures are reported, never silenced,
      * entities are cleaned on clear, on resource stop and on disconnect.

    Everything here spawns NETWORKED entities visible to other players, with
    coat appearances synced through ado_cat_pack_2's State Bag handler.
]]

AdoCat2 = AdoCat2 or {}
exports("GetAppearances", function() return AdoCat2.APPEARANCES end)

local PREFIX = "^5[adocat]^7"
local owned = {}            -- [entity] = { key = ..., kind = "ped"|"object" }
local spawnedProps = false

local function say(msg)
  TriggerEvent("chat:addMessage", { args = { PREFIX, msg } })
end

local function sayErr(msg)
  TriggerEvent("chat:addMessage", { args = { "^1[adocat]^7", msg } })
end

-- ---------------------------------------------------------------------------
-- entity helpers
-- ---------------------------------------------------------------------------
local function batchName(tag)
  local n = 0
  return function() n = n + 1 return ("adocat_%s_%d"):format(tag, n) end
end

local function requestCatModel(timeoutMs)
  if AdoCat2.RequestModel then
    return AdoCat2.RequestModel(timeoutMs)
  end
  local hash = AdoCat2.MODEL_HASH
  timeoutMs = timeoutMs or 5000
  if HasModelLoaded(hash) then return true end
  RequestModel(hash)
  local waited = 0
  while not HasModelLoaded(hash) do
    if waited >= timeoutMs then return false end
    Citizen.Wait(50)
    waited = waited + 50
  end
  return true
end

local function applyCatAppearance(ped, key)
  if exports and exports.ado_cat_pack_2 and exports.ado_cat_pack_2.ApplyAppearance then
    return exports.ado_cat_pack_2:ApplyAppearance(ped, key)
  end
  if AdoCat2.ApplyAppearance then
    return AdoCat2.ApplyAppearance(ped, key)
  end
  return false, "ado_cat_pack_2 ApplyAppearance export is not available"
end

--- CreatePed with arity fallbacks: RedM builds differ on the trailing args.
-- Spawns networked (isNetwork = true, bScriptHostPed = true) so other players see the cat.
local function spawnPed(hash, x, y, z, heading, tag)
  local attempts = {
    function() return CreatePed(hash, x, y, z, heading, true, true, false, false) end,
    function() return CreatePed(hash, x, y, z, heading, true, true, false) end,
    function() return CreatePed(hash, x, y, z, heading, true, true) end,
  }
  for i, fn in ipairs(attempts) do
    local ok, ped = pcall(fn)
    if ok and type(ped) == "number" and ped ~= 0 then
      if i > 1 then say(("note: CreatePed fell back to the %d-argument form on this build"):format(8 - i + 2)) end
      return ped
    end
  end
  return nil
end

--- Portable coordinate read: RedM returns a vector3, some builds/mocks return
--- three numbers. Handle both without assuming the Lua runtime.
local function coordsOf(ent)
  local a, b, c = GetEntityCoords(ent)
  if type(a) == "number" then return a, b, c end
  if a then return a.x, a.y, a.z end
  return 0.0, 0.0, 0.0
end

local function forwardOf(playerPed, distance, lateral)
  local x, y, z = coordsOf(playerPed)
  local h = GetEntityHeading(playerPed)
  local rad = math.rad(h)
  -- +X is forward at heading 0 in this convention
  local fx, fy = -math.sin(rad), math.cos(rad)
  local rx, ry = math.cos(rad), math.sin(rad)
  local px = x + fx * distance + rx * (lateral or 0.0)
  local py = y + fy * distance + ry * (lateral or 0.0)
  local found, gz = GetGroundZFor_3dCoord(px, py, z + 1.0, false)
  return px, py, (found and gz or z), h
end

local function despawn(ent)
  if ent and DoesEntityExist(ent) then
    if NetworkRequestControlOfEntity then
      NetworkRequestControlOfEntity(ent)
    end
    SetEntityAsMissionEntity(ent, false, true)
    DeleteEntity(ent)
  end
end

local function clearAll(silent)
  local n = 0
  for ent in pairs(owned) do
    if DoesEntityExist(ent) then n = n + 1 end
    despawn(ent)
  end
  owned = {}
  spawnedProps = false
  if not silent then say(("cleared %d tester entities"):format(n)) end
end

-- ---------------------------------------------------------------------------
-- /adocat list
-- ---------------------------------------------------------------------------
local function cmdList()
  local mode = AdoCat2.mode or "standalone"
  say(("ado_cat_pack_2 v%s - model %s (0x%08X, hash %s) - mode %s")
    :format(AdoCat2.VERSION or "?", AdoCat2.MODEL_NAME or "?",
            AdoCat2.MODEL_HASH or 0, AdoCat2.MODEL_HASH_STATUS or "?", tostring(mode)))
  local resolved = 0
  for _, a in ipairs(AdoCat2.APPEARANCES or {}) do
    local idx = (mode == "combined") and a.index_combined or a.index_standalone
    if idx ~= nil then resolved = resolved + 1 end
    say(("  %-16s %-28s %-6s index=%s  [%s]")
      :format(a.key, a.name, a.fur, idx ~= nil and tostring(idx) or "unresolved",
              a.index_status or "?"))
  end
  say(("%d/%d indices resolved for mode '%s'")
    :format(resolved, #(AdoCat2.APPEARANCES or {}), tostring(mode)))
  if resolved == 0 then
    sayErr("no outfit index is verified yet, so show/lineup/pair will refuse. "
      .. "This is deliberate: a guessed index puts the wrong cat in the world. "
      .. "See docs/BUILD.md.")
  end
end

-- ---------------------------------------------------------------------------
-- /adocat show <key>
-- ---------------------------------------------------------------------------
local function cmdShow(key, reuse)
  if type(key) ~= "string" then
    sayErr("usage: /adocat show <key>   (keys: see /adocat list)")
    return
  end
  key = key:lower()

  -- validate everything before touching the world
  local entry, err = AdoCat2.Get(key)
  if not entry then sayErr(err); return end
  local index, ierr = AdoCat2.GetOutfitIndex(key)
  if index == nil then sayErr(("cannot show '%s': %s"):format(key, ierr)); return end

  local playerPed = PlayerPedId()
  local ped = reuse
  if not ped or not DoesEntityExist(ped) then
    local x, y, z, h = forwardOf(playerPed, 2.0, 0.0)
    if not requestCatModel(5000) then
      sayErr(("could not load %s - is the stream data installed?"):format(AdoCat2.MODEL_NAME))
      return
    end
    ped = spawnPed(AdoCat2.MODEL_HASH, x, y, z, h + 180.0, key)
    if not ped then sayErr("CreatePed failed on this build"); return end
    SetEntityAsMissionEntity(ped, true, true)
    SetModelAsNoLongerNeeded(AdoCat2.MODEL_HASH)
    PlaceObjectOnGroundProperly(ped)
    owned[ped] = { key = key, kind = "ped", index = index }
  end

  local ok, aerr = applyCatAppearance(ped, key)
  if not ok then
    sayErr(("apply failed for '%s': %s"):format(key, aerr))
    return
  end
  say(("showing %s (entity %d, index %d)"):format(entry.name, ped, index))
end

-- ---------------------------------------------------------------------------
-- /adocat lineup <short|fluffy>
-- ---------------------------------------------------------------------------
local function cmdLineup(length)
  if length ~= "short" and length ~= "fluffy" then
    sayErr("usage: /adocat lineup <short|fluffy>"); return
  end
  local keys = AdoCat2.KeysForLength(length)
  if #keys == 0 then sayErr("no keys for that length"); return end
  -- refuse the whole lineup if any index is unresolved
  for _, k in ipairs(keys) do
    local idx, ierr = AdoCat2.GetOutfitIndex(k)
    if idx == nil then
      sayErr(("lineup refused: %s"):format(ierr)); return
    end
  end
  if not requestCatModel(5000) then sayErr("cat model did not load"); return end
  local playerPed = PlayerPedId()
  local spacing = 1.15
  local base = -spacing * (#keys - 1) / 2.0
  local n = 0
  for i, k in ipairs(keys) do
    local x, y, z, h = forwardOf(playerPed, 3.0, base + spacing * (i - 1))
    local ped = spawnPed(AdoCat2.MODEL_HASH, x, y, z, h + 180.0, k)
    if ped then
      SetEntityAsMissionEntity(ped, true, true)
      PlaceObjectOnGroundProperly(ped)
      owned[ped] = { key = k, kind = "ped" }
      if applyCatAppearance(ped, k) then n = n + 1 end
    end
  end
  SetModelAsNoLongerNeeded(AdoCat2.MODEL_HASH)
  say(("lineup %s: %d/%d cats placed in reference order"):format(length, n, #keys))
end

-- ---------------------------------------------------------------------------
-- /adocat pair <coat>
-- ---------------------------------------------------------------------------
local function cmdPair(coat)
  if type(coat) ~= "string" then sayErr("usage: /adocat pair <coat>"); return end
  coat = coat:lower()
  local keys = AdoCat2.Pair(coat)
  if #keys == 0 then
    sayErr(("unknown coat '%s' (salt, bengal, cinnamon, ghost, calico, tuxedo)")
      :format(coat)); return
  end
  for _, k in ipairs(keys) do
    local idx, ierr = AdoCat2.GetOutfitIndex(k)
    if idx == nil then sayErr(("pair refused: %s"):format(ierr)); return end
  end
  if not requestCatModel(5000) then sayErr("cat model did not load"); return end
  local playerPed = PlayerPedId()
  local n = 0
  for i, k in ipairs(keys) do
    local x, y, z, h = forwardOf(playerPed, 2.4, (i == 1) and -0.75 or 0.75)
    local ped = spawnPed(AdoCat2.MODEL_HASH, x, y, z, h + 180.0, k)
    if ped then
      SetEntityAsMissionEntity(ped, true, true)
      PlaceObjectOnGroundProperly(ped)
      owned[ped] = { key = k, kind = "ped" }
      if applyCatAppearance(ped, k) then n = n + 1 end
    end
  end
  SetModelAsNoLongerNeeded(AdoCat2.MODEL_HASH)
  say(("pair %s: %d/2 placed (%s | %s)"):format(coat, n, keys[1], keys[2] or "?"))
end

-- ---------------------------------------------------------------------------
-- /adocat props
-- ---------------------------------------------------------------------------
local function cmdProps()
  if spawnedProps then say("props already placed - /adocat clear first"); return end
  local playerPed = PlayerPedId()
  local placed, missing = 0, {}
  for i, p in ipairs(AdoCat2.PROPS or {}) do
    local hash = GetHashKey(p.archetype)
    local x, y, z, h = forwardOf(playerPed, 2.6, -1.1 + 1.1 * (i - 1))
    RequestModel(hash)
    local waited = 0
    while not HasModelLoaded(hash) and waited < 3000 do
      Citizen.Wait(50); waited = waited + 50
    end
    if HasModelLoaded(hash) then
      local obj = CreateObject(hash, x, y, z, true, true, false)
      if obj and obj ~= 0 then
        SetEntityHeading(obj, h)
        PlaceObjectOnGroundProperly(obj)
        FreezeEntityPosition(obj, true)
        owned[obj] = { key = p.key, kind = "object" }
        placed = placed + 1
      end
      SetModelAsNoLongerNeeded(hash)
    else
      missing[#missing + 1] = p.archetype
    end
  end
  spawnedProps = (placed > 0)
  if #missing > 0 then
    sayErr(("%d/%d props placed. Missing archetypes: %s. The .ydr/.ytyp binaries "
      .. "are not in this build - see stream/BUILD_BLOCKER.md")
      :format(placed, #(AdoCat2.PROPS or {}), table.concat(missing, ", ")))
  else
    say(("all %d props placed"):format(placed))
  end
end

-- ---------------------------------------------------------------------------
-- command entry
-- ---------------------------------------------------------------------------
--- Nearest ped this tester owns, within radius - used so `/adocat show` twice
--- switches the same animal in place (short -> fluffy -> another coat) instead
--- of stacking cats.
local function nearestOwnedPed(radius)
  local px, py, pz = coordsOf(PlayerPedId())
  local best, bestD = nil, radius or 3.0
  for ent, meta in pairs(owned) do
    if meta.kind == "ped" and DoesEntityExist(ent) then
      local ex, ey, ez = coordsOf(ent)
      local d = math.sqrt((ex - px) ^ 2 + (ey - py) ^ 2 + (ez - pz) ^ 2)
      if d < bestD then bestD, best = d, ent end
    end
  end
  return best
end

RegisterNetEvent("adocat:cmd", function(sub, arg1)
  sub = tostring(sub or "list"):lower()
  if sub == "list" then
    cmdList()
  elseif sub == "show" then
    cmdShow(arg1, nearestOwnedPed(3.0))
  elseif sub == "lineup" then
    cmdLineup(tostring(arg1 or ""):lower())
  elseif sub == "pair" then
    cmdPair(arg1)
  elseif sub == "props" then
    cmdProps()
  elseif sub == "clear" then
    clearAll(false)
  else
    sayErr(("unknown subcommand '%s'"):format(sub))
  end
end)

AddEventHandler("onResourceStop", function(name)
  if name == GetCurrentResourceName() then clearAll(true) end
end)

AddEventHandler("playerDropped", function() clearAll(true) end)

Citizen.CreateThread(function()
  Citizen.Wait(1000)
  say("ado_cat_pack_2 tester ready. /adocat list | show <key> | lineup <short|fluffy> | pair <coat> | props | clear")
  if (AdoCat2.CountResolved and AdoCat2.CountResolved(AdoCat2.mode or "standalone") or 0) == 0 then
    sayErr("no verified outfit indices yet - show/lineup/pair will refuse on purpose (docs/BUILD.md)")
  end
end)
