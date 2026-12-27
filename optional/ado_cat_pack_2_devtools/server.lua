--[[
    ado_cat_pack_2_devtools / server.lua

    Permission gate + command router.  The tester works on LOCAL entities by
    default, so the server only forwards the request to the invoking client
    after an access check.  Nothing is spawned server-side in this build; see
    the "networked" note in README_EN.md for what that means for a
    second-client test.
]]

local ACE = "adocat.admin"          -- add_ace group.admin adocat.admin allow
local OPEN_TO_ALL = false           -- set true on a throwaway local test box only

local ALLOWED = { list = true, show = true, lineup = true, pair = true,
                  props = true, clear = true }

local function allowed(src)
  if src == 0 then return true end                 -- server console
  if OPEN_TO_ALL then return true end
  if IsPlayerAceAllowed(src, ACE) then return true end
  return false
end

local function deny(src)
  TriggerClientEvent("chat:addMessage", src, { args = {
    "^1[adocat]", "not permitted. Ask an admin to run: add_ace <group> " .. ACE .. " allow" } })
end

RegisterCommand("adocat", function(src, args, raw)
  if not allowed(src) then return deny(src) end
  if src == 0 then
    print("[adocat] run this command in-game; the tester spawns local entities on a client")
    return
  end
  local sub = tostring(args[1] or "list"):lower()
  if not ALLOWED[sub] then
    TriggerClientEvent("chat:addMessage", src, { args = {
      "^1[adocat]", ("unknown subcommand '%s'. Try: list, show <key>, lineup <short|fluffy>, pair <coat>, props, clear"):format(sub) } })
    return
  end
  TriggerClientEvent("adocat:cmd", src, sub, args[2], args[3])
end, false)

-- optional: reopen the gate for a specific identifier during a test session
RegisterCommand("adocat_allow_all", function(src, args)
  if src ~= 0 then return deny(src) end
  OPEN_TO_ALL = (tostring(args[1]) == "true")
  print(("[adocat] OPEN_TO_ALL = %s"):format(tostring(OPEN_TO_ALL)))
end, true)

AddEventHandler("playerDropped", function()
  -- the owning client cleans its own entities; nothing to do server side
end)
