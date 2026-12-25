-- Simulated world and dialog. No network calls.
local n=0
local function check(ok,label)assert(ok,label);n=n+1 end
local f=assert(io.open("Modules/Shop.lua"))
local shop=f:read("*a");f:close()
local source=shop:sub(assert(shop:find("    local function destination",1,true)),assert(shop:find("    local function purchaseCategory",1,true))-1)
local function fixture(mode)
    local now,confirmed,window,arrival=0,false,nil,false
    local activated=0
    local moves,logs={},{}
    local calls=0
    local mt={__sub=function(a,b)return {Magnitude=math.abs(a.x-b.x)}end}
    local function pos(x)return setmetatable({x=x},mt)end
    local original={Position=pos(0),Rotation=77}
    local root={Position=original.Position,Anchored=false}
    local character={FindFirstChild=function()return root end,GetPivot=function()return original end}
    function character:PivotTo(target)
        if mode=="returnFail" and target==original then error("return failed") end
        moves[#moves+1]=target
        root.Position=target.Position
        arrival=target~=original
    end
    local over={FindFirstChild=function()return window end}
    local gui={FindFirstChild=function()return over end}
    local player={Character=character,FindFirstChild=function()return gui end}
    local amount={Visible=true,IsA=function()return true end}
    local question={Text=mode=="wrong" and "[Other]" or "Buy [Test]?"}
    local confirm={Visible=true,Active=true,Activated={},IsA=function()return true end}
    local dialog={FindFirstChild=function(_,key)
        if key=="confirm" then return confirm end
        return key=="question" and question or amount
    end}
    local display={Position=pos(100)}
    local prompt={MaxActivationDistance=8,Enabled=true,HoldDuration=.1}
    function prompt:InputHoldBegin()calls=calls+1 end
    function prompt:InputHoldEnd()
        if mode=="throw" then error("shop closed") end
        if mode~="silent" then window=dialog end
    end
    local function lookup()
        if arrival and mode~="missing" then return display,prompt end
    end
    local function wait(seconds)
        now=now+seconds
        if window and amount.Text then
            if mode=="clamp" then amount.Text="1" end
            if mode=="swapped" then question.Text="Buy [Other]?" end
        end
        if mode=="respawn" then player.Character={} end
        if activated>0 and window and mode~="stalled" then
            window=nil
            confirmed=mode=="success" or mode=="partial" or mode=="returnFail"
        end
    end
    local function newFrame(p)
        return setmetatable({Position=p},{__mul=function(t,r)t.Rotation=r;return t end})
    end
    local function activate()
        activated=activated+1
        if mode=="activationError" then error("failed after activation") end
    end
    local env=setmetatable({
        firesignal=mode~="fallback" and mode~="unsupported" and activate or nil,
        getconnections=mode=="fallback" and function()return {{Enabled=true,Function=activate}}end or nil,
        LocalPlayer=player,v25=lookup,v18=function()end,workspace={StreamingEnabled=true},
        locations={ShopGuide=function()return pos(99),mode=="quest" and "Quest" or "Vendor","Test" end,
            ShopLanding=function(_,_,p)if mode~="unsafe" then return p end end},
        Speed_Library={SetNotification=function(_,c)logs[#logs+1]=c.Content end},
        CFrame={new=newFrame},Vector3={zero=pos(0)},task={wait=wait,spawn=function(fn)fn()end},os={clock=function()return now end},
        ReplicatedStorage={client={legacyControllers={DataController=true}}},
        require=function()return {InventoryReplicator={TryIndex=function()
            return confirmed and {{name="Test",sub={Stack=3}}} or {} end}}end
    },{__index=_G})
    local buy=assert(load(source.."return buyTrip","trip","t",env))()
    function player:RequestStreamAroundAsync(point)
        if mode=="duplicate" and point.x>0 then local busy,why=buy("Test",3);check(busy==nil and why=="busy","busy transaction deferred") end
    end
    local bought=buy("Test",mode=="partial" and 5 or 3)
    return moves,logs,calls,original,amount.Text,activated,bought
end
for _,mode in ipairs({"success","deny","missing","silent","stalled","throw","duplicate","wrong","fallback","unsupported","activationError"}) do
    local moves,logs,calls,original,text,activated=fixture(mode)
    check(activated==((mode=="wrong" or mode=="missing" or mode=="silent" or mode=="throw" or mode=="unsupported") and 0 or 1),mode.." confirmation at most once")
    check(#moves==2 and moves[2]==original and moves[1].Rotation==77,mode.." original pivot restored")
    check(calls==(mode=="missing" and 0 or 1),mode.." no second attempt")
    check((logs[#logs]:find("Received",1,true)~=nil)==(mode=="success"),mode.." accurate outcome")
    if mode=="success" then check(text=="3","prefill requested quantity") end
    if mode=="wrong" then check(not text,"unrelated dialog untouched") end

end
local moved,_,calls=fixture("respawn")
check(#moved==1 and calls==0,"respawn not moved")
for _,mode in ipairs({"unsafe","quest"}) do
    local moves,_,attempts=fixture(mode)
    check(#moves==0 and attempts==0,mode.." no move or purchase")
end
for _,call in ipairs({"u15,n1","s2,n7",'"Crab Cage",n8',"u157,1"})do
    check(shop:find("buyTrip("..call..")",1,true),"button binding "..call)
end
local moves,logs,attempts,origin,text,activated,bought=fixture("partial")
check(bought==false and text=="5","partial quantity cannot authorize repeated buys")
check(activated==1 and attempts==1,"partial purchase confirmed once")
check(moves[#moves]==origin and logs[#logs]:find("3 / 5",1,true),"partial order returns and reports actual amount")
for _,mode in ipairs({"clamp","swapped"}) do
    local route,_,_,start,_,count,result=fixture(mode)
    check(count==0 and result==false,mode.." changed order blocked")
    check(route[#route]==start,mode.." restored original position")
end
local _,errors,_,_,_,_,result=fixture("returnFail")
check(result==false and errors[#errors]:find("Return failed",1,true),"stop after failed return")
print(n.." shop trip assertions passed")
