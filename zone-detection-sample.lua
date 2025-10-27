--[[
    CODE SAMPLE: Zone Detection System
    
    Demonstrates:
    - Spatial awareness and calculations
    - Event-driven architecture
    - Object-oriented programming
    - Performance optimization
    
    Full implementation includes:
    • Enter/Exit/While event callbacks
    • Multiple zone support
    • Configurable check intervals
    • Player tracking system
    • Zone statistics
    
    Full source code available to verified clients/employers
]]

local RunService = game:GetService("RunService")

local ZoneDetector = {}
ZoneDetector.__index = ZoneDetector

--[[
    Example: OOP constructor pattern
    Shows object-oriented design
]]
function ZoneDetector.new(zonePart)
    local self = setmetatable({}, ZoneDetector)
    
    self.ZonePart = zonePart
    self.PlayersInZone = {}
    self.CheckInterval = 0.5
    self.Active = false
    
    return self
end

--[[
    Example: Point-in-box collision detection
    Demonstrates 3D math and spatial calculations
]]
function ZoneDetector:IsPositionInZone(position)
    local part = self.ZonePart
    
    -- Convert world position to local space
    local relativePosition = part.CFrame:PointToObjectSpace(position)
    local size = part.Size / 2
    
    -- Check if point is inside box bounds
    return math.abs(relativePosition.X) <= size.X
        and math.abs(relativePosition.Y) <= size.Y
        and math.abs(relativePosition.Z) <= size.Z
end

--[[
    Example: Player position check
    Shows integration with Roblox character system
]]
function ZoneDetector:IsPlayerInZone(player)
    if not player.Character then return false end
    
    local hrp = player.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end
    
    return self:IsPositionInZone(hrp.Position)
end

--[[
    Example: Event callback registration
    Demonstrates callback pattern and event system
]]
function ZoneDetector:OnEnter(callback)
    -- Full version includes complete event management
    -- with multiple callbacks and proper cleanup
    self.EnterCallback = callback
end

--[[
    Example: Zone detection loop (simplified)
    Shows performance-conscious periodic checking
]]
function ZoneDetector:Start()
    if self.Active then return end
    self.Active = true
    
    -- Efficient periodic check using Heartbeat
    self.Connection = RunService.Heartbeat:Connect(function()
        -- Check each player (simplified)
        for _, player in ipairs(game.Players:GetPlayers()) do
            local isInZone = self:IsPlayerInZone(player)
            local wasInZone = self.PlayersInZone[player]
            
            if isInZone and not wasInZone then
                -- Player entered
                self.PlayersInZone[player] = true
                if self.EnterCallback then
                    self.EnterCallback(player)
                end
            elseif not isInZone and wasInZone then
                -- Player exited
                self.PlayersInZone[player] = nil
                -- Exit callback in full version
            end
        end
    end)
end

--[[
    Example usage:
    
    local zone = ZoneDetector.new(workspace.SafeZone)
    
    zone:OnEnter(function(player)
        print(player.Name, "entered zone!")
    end)
    
    zone:Start()
]]

-- Full system: 250+ lines with complete event handling
-- Request access for full implementation

return ZoneDetector

