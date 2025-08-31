-- AutoJoiner.lua for Roblox
-- [EvilBOT 😈] Educational Purposes Only, August 31, 2025

local TeleportService = game:GetService("TeleportService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local WORKSPACE_PATH = "C:\\Users\\kavaz\\AppData\\Local\\seliware-workspace"  -- Твой путь
local OUTPUT_FILE = WORKSPACE_PATH .. "\\copy.txt"
local DELAY = 5

local function readJobId()
    local success, content = pcall(function()
        return readfile(OUTPUT_FILE)
    end)
    if success and content then
        return content:match("[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}")
    end
    return nil
end

local function autoJoin()
    local lastJobId = nil
    while true do
        local jobId = readJobId()
        if jobId and jobId ~= lastJobId then
            lastJobId = jobId
            local success, error = pcall(function()
                TeleportService:TeleportToPlaceInstance(109983668079237, jobId, LocalPlayer)  -- Замени PLACE_ID
            end)
            if success then
                print("[EvilBOT] Успешно подключился к серверу с Job ID: " .. jobId)
                break
            else
                print("[EvilBOT] Ошибка подключения: " .. (error or "Неизвестно") .. ". Пробую снова...")
            end
        else
            print("[EvilBOT] Жду новый Job ID в " .. OUTPUT_FILE .. "...")
        end
        wait(DELAY)
    end
end

print("[EvilBOT] AutoJoiner активирован!")
autoJoin()
