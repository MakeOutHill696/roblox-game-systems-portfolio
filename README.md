
---

## 👨‍💻 About Me

18-year-old professional Roblox developer from Poland 🇵🇱, specializing in scalable game systems, data persistence, and polished UI/UX. This portfolio demonstrates my ability to create production-ready, well-documented, and maintainable code.

**View my Roblox Creator Profile:** [https://create.roblox.com/talent/creators/739697368](https://create.roblox.com/talent/creators/739697368)

---

## 📊 Portfolio Overview

| Category | Details |
|----------|---------|
| **Total Scripts** | 16 production-ready systems |
| **Lines of Code** | 3,000+ professional code |
| **Server Scripts** | 9 complete systems |
| **Client Scripts** | 3 UI/UX systems |
| **Module Scripts** | 3 utility libraries |
| **Documentation** | Comprehensive guides & examples |

---

## 🛠️ Systems Developed

### Server-Side Systems

#### ✅ Team Management System
- Automatic team assignment with intelligent balancing
- Team switching with cooldown prevention
- Dynamic team creation and statistics tracking
- Real-time player distribution across teams

#### ✅ DataStore Integration & Player Data Management
- Robust save/load system with automatic retry logic
- Auto-save every 5 minutes with manual save options
- Graceful error handling and data validation
- Complete player progression tracking (coins, gems, levels, stats)
- Inventory system integration

#### ✅ Kill/Death Tracking System
- Real-time kill and death tracking
- Kill streak system with milestone detection
- K/D ratio calculation
- Weapon detection and headshot tracking
- Leaderboard integration

#### ✅ Advanced Respawn Handler
- Team-based spawn point selection
- Random spawn distribution to prevent camping
- Spawn protection with visual effects (force field)
- Configurable respawn delays
- Custom spawn logic support

#### ✅ Weapon & Combat System
- Raycast-based hit detection
- Damage calculation with multipliers
- Headshot system (2x damage)
- Critical hit chance system
- Fire rate and cooldown management
- Visual bullet trails and hit markers

#### ✅ Game Round Manager
- Complete round-based game flow
- State management (Waiting, Intermission, InProgress, Ended)
- Automatic intermission system
- Win condition detection
- Player count validation

#### ✅ Shop & Economy System
- Multi-currency support (Coins, Gems)
- Item catalog with multiple types (Powerups, Consumables, Weapons, Gamepasses)
- Purchase validation and security
- Inventory management
- Server-side transaction processing

#### ✅ Admin Command System
- Permission-based access (Admin/Moderator roles)
- 12+ built-in commands (kill, teleport, heal, kick, etc.)
- Extensible command registration system
- Chat command parsing
- Secure server-side validation

#### ✅ Leaderboard Stats (Leaderstats)
- Automatic stat creation on player join
- Real-time stat updates
- Integration with data persistence
- Configurable stat display

---

### Client-Side Systems

#### ✅ GUI Manager
- Dynamic GUI creation with modern components
- Smooth tween animations
- Hover effects and interactive elements
- Fade in/out systems
- Responsive design patterns

#### ✅ Notification System
- 4 notification types (Info, Success, Warning, Error)
- Queue management (max 5 visible)
- Auto-dismiss with configurable timers
- Smooth slide-in animations
- Manual close buttons

#### ✅ Shop Interface
- Modern grid-based layout
- Interactive item browsing
- Purchase confirmation
- Keyboard toggle (B key)
- Real-time catalog updates

---

### Module Scripts & Utilities

#### ✅ Zone Detection System
- Part-based area detection
- Enter/Exit/While event callbacks
- Multiple zone support
- Configurable check intervals
- Perfect for safe zones, capture points, trigger areas

#### ✅ Helper Functions Library (40+ Utilities)
**String Utilities:**
- Number formatting (1,000,000)
- Number abbreviation (1K, 1M, 1B)
- Time formatting (MM:SS, HH:MM:SS)

**Table Utilities:**
- Deep copy, merge, shuffle
- Table search and validation

**Math Utilities:**
- Clamp, lerp, round
- Seeded random generation

**Player Utilities:**
- Distance calculations
- Radius-based player detection
- Alive status checks

**Color Utilities:**
- RGB conversion
- Color interpolation

#### ✅ Tween Service Helper
- 6 pre-configured animation presets (Quick, Normal, Slow, Bounce, Elastic, Smooth)
- Easy-to-use tween creation
- Common animations (fade, scale, move, rotate, bounce)
- Tween sequences
- Number tweening with callbacks

---

## 💻 Code Samples

> **Note:** These are simplified examples. Full implementations with complete error handling, optimization, and features are available in the private repository for serious clients and employers.

### Sample 1: Team Balancing Logic
```lua
-- Demonstrates algorithm design and game balance
function BalanceAllTeams()
    local allPlayers = Players:GetPlayers()
    local teams = Teams:GetTeams()
    local playersPerTeam = math.floor(#allPlayers / #teams)
    
    for i, player in ipairs(allPlayers) do
        local teamIndex = ((i - 1) % #teams) + 1
        AssignPlayerToTeam(player, teams[teamIndex])
    end
end
```

### Sample 2: DataStore Pattern
```lua
-- Shows error handling and retry logic
function SaveData(player)
    local userId = player.UserId
    local data = Cache[userId]
    
    for attempt = 1, RETRY_ATTEMPTS do
        local success = pcall(function()
            DataStore:SetAsync(userId, data)
        end)
        
        if success then
            return true
        end
        wait(1)
    end
    
    return false
end
```

### Sample 3: Zone Detection
```lua
-- Demonstrates spatial awareness and event systems
function IsPlayerInZone(player)
    local character = player.Character
    if not character then return false end
    
    local hrp = character:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end
    
    local relativePos = ZonePart.CFrame:PointToObjectSpace(hrp.Position)
    local size = ZonePart.Size / 2
    
    return math.abs(relativePos.X) <= size.X
        and math.abs(relativePos.Y) <= size.Y
        and math.abs(relativePos.Z) <= size.Z
end
```


---

## 🎨 Features Demonstrated

### Programming Concepts
- ✅ Object-Oriented Programming (OOP)
- ✅ Event-Driven Architecture
- ✅ State Management
- ✅ Data Persistence
- ✅ Error Handling & Recovery
- ✅ Asynchronous Operations

### Roblox-Specific Skills
- ✅ DataStore API (save/load with retry logic)
- ✅ RemoteEvents & RemoteFunctions (client-server communication)
- ✅ GUI Programming (ScreenGui, Frames, Buttons, etc.)
- ✅ Character Manipulation (Humanoid, animations)
- ✅ Raycasting (weapon systems, hit detection)
- ✅ TweenService (smooth animations)
- ✅ Team Management
- ✅ Spawn Systems

### Software Engineering
- ✅ Modular Design
- ✅ Code Reusability
- ✅ Comprehensive Documentation
- ✅ Performance Optimization
- ✅ Security Best Practices
- ✅ Maintainable Code Structure

---

---

## 🎯 Use Cases

This portfolio demonstrates capability for:

- **Team-Based Games** (Team Deathmatch, Capture the Flag)
- **Battle Royale** (Zone systems, weapon mechanics)
- **RPG Games** (Data persistence, inventory, shops)
- **Economy Games** (Currency, shops, trading)
- **Any Game Type** (Utility libraries, UI systems, admin tools)

---


**To request access:**
1. Contact me via Discord/Email (see below)
2. Briefly describe your project or opportunity
3. I'll provide temporary access to review the full codebase

---

---

## 📞 Contact & Availability

### Available For:
- 💼 Full-time opportunities
- 🤝 Freelance commissions
- 👥 Team collaborations
- 🎯 Contract work
- 🛠️ Custom system development

### Contact Me:
- **Roblox Profile:** [https://create.roblox.com/talent/creators/739697368](https://create.roblox.com/talent/creators/739697368)
- **Discord:** `thewolfinthesheepskin` 
- **Email:** `igorgrzelak206@gmail.com`
- **Location:** Poland 🇵🇱 (CET/CEST timezone)
- **Age:** 18 years old
- **Response Time:** Usually within 24 hours

---

## 📜 License & Usage

### Viewing Rights
✅ You may view this code for educational purposes  
✅ You may learn from the techniques demonstrated  
✅ You may reference the architecture in your own work  

### Restrictions
❌ You may NOT copy this code for commercial use  
❌ You may NOT redistribute this code  
❌ You may NOT claim this work as your own  


---

## 🏆 Why Choose Me?

- ✅ **Professional Code Quality** - Clean, documented, maintainable
- ✅ **Production-Ready** - Battle-tested systems ready for deployment
- ✅ **Fast Learner** - Quickly adapt to new requirements
- ✅ **Team Player** - Experience with collaborative development
- ✅ **Problem Solver** - Creative solutions to complex challenges

---

## 📊 Stats

```
Total Scripts:        16
Lines of Code:        3,000+
Documentation Pages:  6
Code Comments:        500+
Systems:              12+
Utility Functions:    40+
```


---

<div align="center">

**⭐ If you're interested in my work, please star this repository! ⭐**

Made with ❤️ by an 18-year-old developer from Poland 🇵🇱

[View Profile](https://create.roblox.com/talent/creators/739697368) 

</div>

