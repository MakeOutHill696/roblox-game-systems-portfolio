--[[
    CODE SAMPLE: DataStore Integration
    
    Demonstrates:
    - DataStore API usage
    - Error handling with retry logic
    - Data validation
    - Asynchronous operations
    
    Full implementation includes:
    • Auto-save system (every 5 minutes)
    • Complete data structure management
    • Save on player leave
    • Save on server shutdown
    • In-memory caching for performance
    • Data migration support
    
    Full source code available to verified clients/employers
]]

local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")

local PlayerDataStore = DataStoreService:GetDataStore("PlayerData_v1")
local DataManager = {}

-- Configuration
local CONFIG = {
    RetryAttempts = 3,
    RetryDelay = 1
}

--[[
    Example: Robust save with retry logic
    Demonstrates error handling and persistence
]]
function DataManager.SaveData(player, data)
    local userId = player.UserId
    local success = false
    
    -- Retry logic for network reliability
    for attempt = 1, CONFIG.RetryAttempts do
        success = pcall(function()
            PlayerDataStore:SetAsync(userId, data)
        end)
        
        if success then
            print("[DataManager] Saved data for", player.Name)
            return true
        else
            warn("[DataManager] Save attempt", attempt, "failed")
            wait(CONFIG.RetryDelay)
        end
    end
    
    warn("[DataManager] Failed to save after", CONFIG.RetryAttempts, "attempts")
    return false
end

--[[
    Example: Safe data loading with fallback
    Shows defensive programming and data validation
]]
function DataManager.LoadData(player)
    local userId = player.UserId
    local data = nil
    local success = false
    
    -- Attempt to load with error handling
    success, data = pcall(function()
        return PlayerDataStore:GetAsync(userId)
    end)
    
    if success and data then
        -- Validate data structure (simplified)
        if type(data) == "table" then
            return data
        end
    end
    
    -- Return default data if load fails
    return {
        Coins = 0,
        Level = 1,
        -- Full version includes complete data structure
    }
end

--[[
    Example: Safe value update
    Demonstrates path-based data access
]]
function DataManager.UpdateValue(data, path, value)
    local keys = string.split(path, ".")
    local current = data
    
    -- Navigate to target location
    for i = 1, #keys - 1 do
        if not current[keys[i]] then
            current[keys[i]] = {}
        end
        current = current[keys[i]]
    end
    
    -- Set the value
    current[keys[#keys]] = value
end

-- Example usage:
-- DataManager.UpdateValue(playerData, "Stats.Kills", 10)

-- Full system: 300+ lines with complete data management
-- Request access for full implementation with auto-save, caching, etc.

return DataManager

