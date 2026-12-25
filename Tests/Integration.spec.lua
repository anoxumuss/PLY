-- Offline tests: only pure local helpers are executed. No gameplay code runs.
local M = dofile("Integration.lua")
local total = 0
local function check(condition, name)
    assert(condition, name)
    total = total + 1
end
local attempts, messages = {}, {}
local allowed = {Good=true, Missing=true, Bad=true, Empty=true, Loop=true}
local get, cache, statuses
get, cache, statuses = M.newLoader(allowed, function(name)
    if name ~= "Missing" then return name end
end, function(name)
    attempts[name] = (attempts[name] or 0) + 1
    if name == "Bad" then error("test error") end
    if name == "Empty" then return nil end
    if name == "Loop" then check(get("Loop") == nil, "recursive load rejected") end
    return {name=name}
end, function(message) messages[#messages+1] = message end)
check(get("Good").name == "Good", "valid local module")
check(get("Good") == cache.Good and attempts.Good == 1, "cache")
check(get("Unknown") == nil and statuses.Unknown == nil, "allow list")
check(get({}) == nil and get(nil) == nil, "invalid names")
check(get("Missing") == nil and statuses.Missing.state == "missing", "missing")
check(get("Bad") == nil and statuses.Bad.state == "error", "reported require error")
check(get("Bad") == nil and attempts.Bad == 1, "failure not repeated")
check(get("Empty") == nil and statuses.Empty.state == "error", "nil rejected")
check(get("Loop").name == "Loop", "recursive parent completes")
check(#messages == 3, "warnings")
check(statuses.Good.state == "ready", "ready status")
check(M.profileName("Default_1") == "Default_1", "valid profile")
check(M.profileName("My profile") == "My profile", "profile with spaces")
for _, v in ipairs({"", "../secret", "a/b", "a\\b", ".", "a.json", "x:"}) do
    check(M.profileName(v) == nil, "unsafe profile: " .. v)
end
check(M.profileName(1) == nil, "numeric profile rejected")
check(M.profileName(string.rep("a",65)) == nil, "overlong profile rejected")
local cycle = {ok=true, unsupported=function() end}; cycle.self = cycle
local copied = M.copyJSON(cycle)
check(copied.ok == true and copied.unsupported == nil and copied.self == nil, "JSON-safe copy")
check(M.copyJSON(math.huge) == nil and M.copyJSON(0/0) == nil, "nonfinite values")
check(M.validateProfile("wrong") == nil, "invalid root")
check(M.validateProfile({Config=12}) == nil, "invalid config")
check(M.validateProfile({Config={},Var=true}) == nil, "invalid vars")
check(M.validateProfile({Config={SavedPosition={x=1,y=2}}}) == nil, "incomplete vector")
local conf, vars = M.validateProfile({Config={Enabled=false,SavedPosition={x=0,y=2,z=3}},Var={value=4}})
check(conf.Enabled == false and conf.SavedPosition.x == 0 and vars.value == 4, "valid config")
check(M.validateProfile({Enabled=true}).Enabled, "legacy flat profile")
local opts = M.normalizeOptions({"A", "B", "A", false, false, 2, {}})
check(#opts == 4 and opts[3] == false, "deduplication and scalar options")
local input = {"B","none","B","A"}
local selected = M.normalizeSelection(opts,input,true)
check(#selected == 2 and selected[1] == "B" and selected[2] == "A" and #input==4, "multi-select filters and copies")
check(M.normalizeSelection(opts,"missing",false) == nil, "invalid selection cleared")
check(M.normalizeSelection(opts,false,false) == false, "false selection preserved")
check(#M.normalizeSelection(opts,nil,true) == 0, "empty multi-select")
for _, name in ipairs({"CON", "nul", "COM1", "lpt9", "PRN", "AUX", "A "}) do
    check(M.profileName(name) == nil, "unsafe filesystem name")
end
check(M.profileName("COM10")=="COM10", "ordinary name, not a reserved device")
check(M.validateProfile({Config={1,2,3}})==nil, "config dictionary required")
check(M.validateProfile({Config={List={[1]="a",[3]="c"}}})==nil, "sparse arrays rejected")
check(M.validateProfile({Config={List={[1]="a",a="b"}}})==nil, "mixed arrays rejected")
check(M.validateProfile({Config={N=math.huge}})==nil, "nonfinite import rejected")
check(M.validateProfile({Config={N=function()end}})==nil, "unserializable import rejected")
local cyclic={}; cyclic.value=cyclic
check(M.validateProfile(cyclic)==nil, "cyclic import rejected")
local deep={}; local cursor=deep
for i=1,30 do cursor.next={};cursor=cursor.next end
check(M.validateProfile(deep)==nil, "deep import rejected")
check(M.validateProfile({Config={N=string.rep("a",65537)}})==nil, "oversized field rejected")
local accepted = M.validateProfile({Config={Known=5,Unknown=6,Flag=false}}, {Known=0,Flag=true})
check(accepted.Known==5 and accepted.Flag==false and accepted.Unknown==nil, "unknown setting ignored")
check(M.validateProfile({Config={Known="5"}}, {Known=0})==nil, "type mismatch rejected")
local list = M.listProfiles({"x/Default.json", "x/default.json", "x/CON.json", "x/Valid.json", "x/Valid.json", "x/foo.txt", 42}, true)
check(#list==2 and list[1]=="Default" and list[2]=="Valid","single deduplicated safe profile list")
check(#M.listProfiles(nil,false)==0, "missing directory result")
check(M.displayText(false)=="false" and M.displayText(nil)=="" and M.displayText(0)=="0","value display normalization")
check(#M.normalizeSelection(nil,{"A"},true)==0,"invalid selection source")
local mutable={Ok=true}
local lookup, _, state=M.newLoader(mutable, function(n) return n end, function(n) return n end)
mutable.Later=true
check(lookup("Later")==nil and state.Later==nil,"copy immutable allowlist")
local broken=M.newLoader({No=true},function() return nil end,function() end,function() error("logging error") end)
check(broken("No")==nil,"logging failure contained")
local environment={}
local session=M.claimSession(environment)
check(session and session.state=="initializing" and environment.NewFishLocalSession==session,"initial session recorded")
check(M.claimSession(environment)==nil,"duplicate launch rejected")
session.state="failed"
check(M.claimSession(environment)==nil,"partial failure requires a fresh session")
check(M.claimSession(nil)==nil,"invalid environment rejected")
local ok, reason=M.tryStorage(function() return false, "disk full" end)
check(ok==false and reason=="disk full","explicit storage failure")
check(M.tryStorage(function() end)==true,"nil storage return means success")
check(M.tryStorage(function() return true end)==true,"true storage return means success")
check(M.tryStorage(function() error("permission denied") end)==false,"storage exception contained")
check(M.tryStorage(nil)==false,"missing storage adapter")
local cases=M.listProfiles({"folder/sample.json","folder/Sample.json","folder/default.json"},true)
check(#cases==2 and cases[1]=="Sample" and cases[2]=="default","choose actual deterministic profile filenames")
local reordered=M.listProfiles({"folder/default.json","folder/Sample.json","folder/sample.json"},true)
check(table.concat(cases,"|")==table.concat(reordered,"|"),"same names regardless of listing order")
local depGet, _, depStatus=M.newLoader({Text=true,Number=true,Boolean=true,Function=true,Disabled=true},function(n)return n end,function(n)
    if n=="Text" then return "not an interface" end
    if n=="Number" then return 42 end
    if n=="Boolean" then return true end
    if n=="Function" then return function()end end
    return {Availability="unavailable",Reason="intentionally disabled"}
end)
for _,n in ipairs({"Text","Number","Boolean"}) do
    check(depGet(n)==nil and depStatus[n].state=="error","invalid dependency export: "..n)
end
check(type(depGet("Function"))=="function" and depStatus.Function.state=="ready","function module interface accepted")
check(depGet("Disabled").Availability=="unavailable" and depStatus.Disabled.state=="unavailable","unavailable module distinguished from ready")
local live={AutoPotionRunning=true,AutoTotemRunning=true,InfSundialRunning=true,
    TotemLock=true,TotemSummoned=true,LastCycle="morning",isFishing=true,
    BreakStreakCurrent=22,PotionCooldowns={A=100},AutoPotionEnabled=false,SelectedPotions={"A"}}
local saved=M.profileSettings(live)
local imported=M.validateProfile({Config=live},live)
for key in pairs(live) do
    if key~="AutoPotionEnabled" and key~="SelectedPotions" then
        check(saved[key]==nil and imported[key]==nil,"skip transient "..key)
    end
end
check(saved.AutoPotionEnabled==false and imported.SelectedPotions[1]=="A","user preferences preserved")
saved.SelectedPotions[1]="B"
check(live.SelectedPotions[1]=="A" and live.TotemLock,"saving does not mutate session")
print(tostring(total) .. " offline integration assertions passed")
