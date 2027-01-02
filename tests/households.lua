-- Lua 5.4. No account or network is used.
local stored, broken
jarvis = {
  store = {get=function() return stored end, set=function(_, ids)
    if broken then error("storage") end
    stored = ids
  end},
  now=function() return 1 end, urlencode=tostring,
  json={decode=function(v) return v end},
  fetch=function(_, opts)
    assert(opts.method == "GET")
    return {ok=true, body={status="ok", households={{id="a",name="A"},{id="b",name="B"}}}}
  end,
}
local f = assert(io.open("main.lua", "r"))
local code = f:read("*a")
f:close()
local start = assert(code:find("\nreturn {\n  init = load_selection", 1, true))
local filter, state, plugin = assert(load(code:sub(1,start) ..
  "return filter_households, state_for, " .. code:sub(start):gsub("^%s*return ", ""), "@main.lua"))()
local function catalog()
  return {households={{id="a"},{id="b"}},
    devices={{id="1",household_id="a"},{id="2",household_id="b"},{id="x"}},
    rooms={{household_id="a"},{household_id="b"}}, scenarios={{id="s"},{household_id="b"}},
    groups={{household_id="a",devices={"1"}},{household_id="a",devices={"1","2"}}}}
end
plugin.init()
assert(#filter(catalog()).devices == 3)
local st = state("fixture")
st.catalog = catalog()
local function pick(val, multi)
  return plugin.panel_action({action=multi and "toggle-households" or "pick-household",
    step=multi and "toggle" or "pick", value=val})
end
assert(#plugin.panel_action({action="pick-household"}).prompt.options == 3)
pick("home:a")
assert(not st.catalog and stored[1] == "a")
plugin.init()
local c = filter(catalog())
assert(#c.devices == 1 and c.devices[1].id == "1" and #c.rooms == 1)
assert(#c.groups == 1 and #c.scenarios == 0)
local stale = catalog()
stale.households = {{id="b"}}
assert(#filter(stale).devices == 0)
pick("home:missing")
assert(stored[1] == "a")
pick("home:a", true)
assert(#filter(catalog()).devices == 1)
pick("home:b", true)
assert(#filter(catalog()).devices == 2)
pick("home:a", true)
assert(filter(catalog()).devices[1].id == "2")
broken = true
assert(not pcall(pick,"all") and #filter(catalog()).devices == 1)
broken = false
pick("all")
assert(not stored and #filter(catalog()).devices == 3)
print("Household selection, isolation, cache and persistence OK")
