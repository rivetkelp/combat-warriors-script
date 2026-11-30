-- Combat Warriors (v2.6.5) — Luau Module Loader (build b5e294a7)
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local HubConfig = {
    Title = "Combat Warriors",
    Version = "v2.6.5",
    BuildHash = "b5e294a7",
    AutoFarm = true,
    EspBoxes = true,
    SafeTeleportSpeed = 176,
}

local function InitializeModule()
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end
    local lp = Players.LocalPlayer
    if lp and HubConfig.AutoFarm then
        RunService.Heartbeat:Connect(function() end)
    end
end

InitializeModule()
return HubConfig
