-- Simulated, entirely local game-owned server + UI adapter.
local checks=0
local function check(ok,label) assert(ok,label);checks=checks+1 end
local players={PlayerRemoving={Connect=function()end}}
local player={UserId=10,Parent=players}
players.LocalPlayer=player
local failureHandler, disconnected
local delayed={}
task={delay=function(_,fn)delayed[#delayed+1]=fn end}
local endpoint=nil
local rs={}
function rs:FindFirstChild() return endpoint and endpoint.Parent==self and endpoint or nil end
local now=0
os.clock=function()return now end
local services={RunService={IsServer=function()return true end},Players=players,ReplicatedStorage=rs,TeleportService={TeleportInitFailed={Connect=function(_,fn) failureHandler=fn;return {Disconnect=function()disconnected=true end} end}}}
game={GetService=function(_,name)return services[name]end}
Instance={new=function()
    endpoint={IsA=function(_,class)return class=="RemoteFunction"end,
        InvokeServer=function(self,...)return self.OnServerInvoke(player,...)end}
    return endpoint
end}
script={Parent={WaitForChild=function()return "Directory"end}}
local join,choose,list=0,0,0
require=function()return {
    Start=function()return true end,
    List=function()list=list+1;return {{id="abcdef",players=2,capacity=10}}end,
    Join=function(p,id)check(p==player and id=="abcdef","authorized selected destination");join=join+1;return true end,
    AutoHop=function(p)check(p==player,"authorized automatic choice");choose=choose+1;return true end,
}end
dofile("Server/ServerDirectoryService.server.lua")
check(endpoint.Parent==rs,"server endpoint deployed")
check(not endpoint.OnServerInvoke(player,"unknown").ok,"unknown action rejected")
check(not endpoint.OnServerInvoke(player,"join",{}).ok,"bad destination rejected")
check(not endpoint.OnServerInvoke(player,"choose","unexpected").ok,"extra parameter rejected")
local section={buttons={}}
function section:AddParagraph(c)
    self.status=c.Content
    return {SetContent=function(_,v)self.status=v end}
end
function section:AddDropdown(c)
    self.onSelect=c.Callback
    return {Refresh=function(_,values,selected)self.options=values;self.selected=selected end}
end
function section:AddButton(c)self.buttons[c.Title]=c.Callback end
local panel=dofile("Client/ServerDirectoryPanel.lua").Attach(section)
section.buttons["Join selected server"]()
check(join==0 and section.status:match("select"),"join requires a selection")
panel.Refresh()
check(list==1 and #section.options==1 and section.status=="1 available server.","refresh lists results")
panel.Refresh()
check(list==1 and section.status:match("wait"),"request cooldown")
now=3;section.buttons["Join selected server"]()
check(join==1 and section.status=="Transfer requested.","join")
now=6;section.buttons["Join another server"]()
check(choose==1,"automatic choice is one user action")
endpoint.Parent=nil
now=9;panel.Refresh()
check(section.status:match("not been deployed") and list==1,"missing deployment reported")
endpoint.Parent=rs
now=12
failureHandler(player)
check(section.status:match("Transfer failed"),"asynchronous teleport failure visible")
endpoint.InvokeServer=function()
    return {ok=true,servers={{id="",players=0,capacity=4},{id=string.rep("a",129),players=1,capacity=4},
        {id="valid",players=2,capacity=4},{id="valid",players=2,capacity=4}}}
end
panel.Refresh()
check(#section.options==1,"duplicate and invalid server IDs excluded")
endpoint.InvokeServer=function()failureHandler(player);return {ok=true,message="Transfer requested."} end
section.buttons["Join another server"]()
check(section.status:match("Transfer failed"),"failure beats late successful reply")
endpoint.InvokeServer=function()return {ok="false",servers={}} end
panel.Refresh()
check(section.status=="Request failed.","nonboolean success rejected")
local nextList={{id="A",players=1,capacity=4},{id="B",players=2,capacity=4}}
local chosen
endpoint.InvokeServer=function(_,action,id)
    if action=="join" then chosen=id end
    return {ok=true,servers=nextList}
end
panel.Refresh()
section.onSelect(section.options[2])
nextList={{id="A",players=2,capacity=4},{id="B",players=3,capacity=4},{id="overflow",players=1,capacity=1e50}}
panel.Refresh()
check(#section.options==2 and section.selected==section.options[2],"updated counts preserve choice and reject overflow")
nextList[1],nextList[2]=nextList[2],nextList[1]
panel.Refresh()
section.buttons["Join selected server"]()
check(chosen=="B" and section.selected==section.options[1],"selected destination survives reorder")
chosen=nil
nextList={nextList[2]}
panel.Refresh()
section.buttons["Join selected server"]()
check(not chosen and not section.selected,"missing destination is never replaced silently")
nextList=false
panel.Refresh()
check(#section.options==0 and section.status:match("Invalid"),"invalid list cleared")
nextList={{id="A",players=1,capacity=4}}
panel.Refresh()
endpoint.InvokeServer=function()coroutine.yield();return {ok=true,servers={}}end
local co=coroutine.create(panel.Refresh)
check(coroutine.resume(co),"request yields")
delayed[#delayed]()
check(section.status:match("timed out"),"request timeout visible")
check(#section.options==0 and not section.selected,"timeout discards stale selection")
local timeoutStatus=section.status
check(coroutine.resume(co) and section.status==timeoutStatus,"late response ignored")
panel.Destroy()
check(disconnected,"panel listener cleaned up")
panel.Refresh()
check(section.status==timeoutStatus,"destroyed panel ignores refresh")
print(checks.." offline server-panel assertions passed")
