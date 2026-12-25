-- For authorized use in a normal game-owned client UI.
-- Attach to an existing GUI section exposing AddParagraph/AddDropdown/AddButton.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TeleportService = game:GetService("TeleportService")
local Players = game:GetService("Players")
local Panel = {}
local ENDPOINT = "PLYServerDirectoryRequest"
function Panel.Attach(section)
    assert(type(section) == "table", "GUI section required")
    local status = section:AddParagraph({Title = "Public servers", Content = "Choose Refresh to view available servers."})
    local selected, destinations, busy = nil, {}, false
    local destroyed, requestId = false, 0
    local failureVersion = 0
    local failureConnection = TeleportService.TeleportInitFailed:Connect(function(player)
        if not destroyed and player == Players.LocalPlayer then
            failureVersion = failureVersion + 1
            status:SetContent("Transfer failed. Refresh servers and try again.")
        end
    end)
    local dropdown = section:AddDropdown({
        Title = "Available servers", Options = {}, Default = nil,
        Callback = function(value) selected = value end,
    })
    local function clearList()
        selected,destinations=nil,{}
        dropdown:Refresh({},nil)
    end
    local function request(action, id)
        if busy or destroyed then return end
        local endpoint = ReplicatedStorage:FindFirstChild(ENDPOINT)
        if not endpoint or not endpoint:IsA("RemoteFunction") then
            clearList()
            status:SetContent("Server directory has not been deployed in this game.")
            return
        end
        busy = true
        requestId = requestId + 1
        local token, previousFailure = requestId, failureVersion
        task.delay(15, function()
            if not destroyed and busy and token == requestId then
                busy = false
                requestId = requestId + 1
                if action=="list" then clearList() end
                status:SetContent("Request timed out. Try again.")
            end
        end)
        status:SetContent(action == "list" and "Refreshing servers…" or "Requesting transfer…")
        local ok, result = pcall(function() return endpoint:InvokeServer(action, id) end)
        if destroyed or token ~= requestId then return end
        busy = false
        if action ~= "list" and previousFailure ~= failureVersion then return end
        if not ok or type(result) ~= "table" or result.ok ~= true then
            status:SetContent(type(result) == "table" and type(result.message) == "string" and result.message or "Request failed.")
            return
        end
        if action ~= "list" then
            status:SetContent(type(result.message) == "string" and result.message or "Transfer requested.")
            return
        end
        if type(result.servers)~="table" then
            clearList()
            status:SetContent("Invalid server list. Refresh and try again.")
            return
        end
        local previousId=selected and destinations[selected]
        local retained
        local options, nextDestinations, seen = {}, {}, {}
        for index, row in ipairs(result.servers) do
            if index > 100 then break end
            if type(row) == "table" and type(row.id) == "string"
                and #row.id > 0 and #row.id <= 128 and not seen[row.id]
                and type(row.players) == "number" and type(row.capacity) == "number"
                and row.players >= 0 and row.players % 1 == 0
                and row.capacity <= 2147483647 and row.capacity > row.players and row.capacity % 1 == 0 then
                seen[row.id] = true
                local label = string.format("Server %d · %d/%d players", index, row.players, row.capacity)
                options[#options + 1] = label
                nextDestinations[label] = row.id
                if row.id==previousId then retained=label end
            end
        end
        -- Row numbers and counts can change while refreshing. Never silently
        -- substitute a different destination for one that disappeared.
        destinations, selected = nextDestinations, retained
        if not previousId then selected=options[1] end
        dropdown:Refresh(options, selected)
        if #options==0 then
            status:SetContent("No other available public servers.")
        elseif not selected then
            status:SetContent("Selected server is no longer available. Choose another server.")
        else
            status:SetContent(#options==1 and "1 available server." or tostring(#options).." available servers.")
        end
    end
    section:AddButton({Title = "Refresh servers", Callback = function() request("list") end})
    section:AddButton({Title = "Join selected server", Callback = function()
        if destroyed then return end
        local id = selected and destinations[selected]
        if not id then status:SetContent("Refresh and select a server first."); return end
        request("join", id)
    end})
    section:AddButton({Title = "Join another server", Callback = function() request("choose") end})
    return {
        Refresh = function() request("list") end,
        Destroy = function()
            if destroyed then return end
            destroyed = true
            requestId = requestId + 1
            failureConnection:Disconnect()
        end,
    }
end
return Panel
