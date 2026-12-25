-- For authorized use in a normal game-owned client UI.
-- Attach to an existing GUI section exposing AddParagraph/AddDropdown/AddButton.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Panel = {}
local ENDPOINT = "PLYServerDirectoryRequest"
function Panel.Attach(section)
    assert(type(section) == "table", "GUI section required")
    local status = section:AddParagraph({Title = "Public servers", Content = "Choose Refresh to view available servers."})
    local selected, destinations, busy = nil, {}, false
    local dropdown = section:AddDropdown({
        Title = "Available servers", Options = {}, Default = nil,
        Callback = function(value) selected = value end,
    })
    local function request(action, id)
        if busy then return end
        local endpoint = ReplicatedStorage:FindFirstChild(ENDPOINT)
        if not endpoint or not endpoint:IsA("RemoteFunction") then
            status:SetContent("Server directory has not been deployed in this game.")
            return
        end
        busy = true
        status:SetContent(action == "list" and "Refreshing servers…" or "Requesting transfer…")
        local ok, result = pcall(function() return endpoint:InvokeServer(action, id) end)
        busy = false
        if not ok or type(result) ~= "table" or not result.ok then
            status:SetContent(type(result) == "table" and type(result.message) == "string" and result.message or "Request failed.")
            return
        end
        if action ~= "list" then
            status:SetContent(result.message or "Transfer requested.")
            return
        end
        local options, nextDestinations = {}, {}
        for index, row in ipairs(type(result.servers) == "table" and result.servers or {}) do
            if index > 100 then break end
            if type(row) == "table" and type(row.id) == "string"
                and type(row.players) == "number" and type(row.capacity) == "number" then
                local label = string.format("Server %d · %d/%d players", index, row.players, row.capacity)
                options[#options + 1] = label
                nextDestinations[label] = row.id
            end
        end
        destinations, selected = nextDestinations, options[1]
        dropdown:Refresh(options, selected)
        status:SetContent(#options == 0 and "No other available public servers." or tostring(#options) .. " available servers.")
    end
    section:AddButton({Title = "Refresh servers", Callback = function() request("list") end})
    section:AddButton({Title = "Join selected server", Callback = function()
        local id = selected and destinations[selected]
        if not id then status:SetContent("Refresh and select a server first."); return end
        request("join", id)
    end})
    section:AddButton({Title = "Find a server for me", Callback = function() request("choose") end})
    return {Refresh = function() request("list") end}
end
return Panel
