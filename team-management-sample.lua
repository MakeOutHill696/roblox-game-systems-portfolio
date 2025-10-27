--[[
    CODE SAMPLE: Team Management System
    
    This is a simplified example demonstrating:
    - Team balancing algorithms
    - Player assignment logic
    - Event handling patterns
    
    Full implementation includes:
    • Team switching with cooldown system
    • Advanced balancing algorithms
    • Team statistics tracking
    • Integration with spawn systems
    • Complete error handling
    
    Full source code available to verified clients/employers
    Contact for access to private repository
]]

local Players = game:GetService("Players")
local Teams = game:GetService("Teams")

local TeamManager = {}

--[[
    Example: Basic team balancing algorithm
    Shows understanding of game balance and fair play
]]
function TeamManager.GetSmallestTeam()
    local smallestTeam = nil
    local smallestCount = math.huge
    
    for _, team in ipairs(Teams:GetTeams()) do
        local playerCount = #team:GetPlayers()
        if playerCount < smallestCount then
            smallestCount = playerCount
            smallestTeam = team
        end
    end
    
    return smallestTeam
end

--[[
    Example: Balanced player assignment
    Demonstrates algorithm design for fair team distribution
]]
function TeamManager.BalanceAllTeams()
    local allPlayers = Players:GetPlayers()
    local teams = Teams:GetTeams()
    
    -- Calculate players per team
    local playersPerTeam = math.floor(#allPlayers / #teams)
    
    -- Distribute players evenly
    for i, player in ipairs(allPlayers) do
        local teamIndex = ((i - 1) % #teams) + 1
        -- AssignPlayerToTeam logic in full version
        player.Team = teams[teamIndex]
    end
end

--[[
    Example: Team statistics
    Shows data structure design and information processing
]]
function TeamManager.GetTeamStats()
    local stats = {}
    
    for _, team in ipairs(Teams:GetTeams()) do
        stats[team.Name] = {
            PlayerCount = #team:GetPlayers(),
            TeamColor = team.TeamColor,
            -- Full version includes:
            -- • Average player level
            -- • Team score
            -- • Win/loss ratio
            -- • And more...
        }
    end
    
    return stats
end

-- Full system includes 200+ lines with complete functionality
-- Request access for full implementation

return TeamManager

