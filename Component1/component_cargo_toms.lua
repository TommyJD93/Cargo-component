--[[
    Project: The Super Script
    Component: Cargo (Toms - Uber Version)
    Role: Narrative & Mission Orchestration
    Integration: Leverages functions_ctld.lua (blue_ctld_helis)
--]]

-- [[ NAMESPACE INITIALIZATION ]]
TomsCargo = TomsCargo or {}
TomsCargo.Programs = {}
TomsCargo.Subroutines = {}
TomsCargo.ActiveTasks = {} 
TomsCargo.ActiveGroups = {}
TomsCargo.VitalGroups = {} -- Groups that trigger failure/penalties on death
TomsCargo.ActiveMission = {
    CurrentGoal = 1,
    Goals = {},
    StartTime = 0,
    Losses = 0,
    SafetyMargin = 1.0, -- Multiplier for performance
    BonusMerit = 0
}

-- [[ GLOBAL CONFIGURATION ]]
TomsCargo.Config = {
    Name = "Cargo Component",
    Value = 3,              -- Scaling Parameter (1-10)
    Debug = false,          -- Debug Mode
    ActiveProgram = nil,    -- Currently running program ID
    Dinars = 0,             -- Logistics Economy
    Characters = {
        HQ = { name = "OVERLORD", color = "White" },
        Field = { name = "COLT 1-1", color = "Green" },
        Medical = { name = "MEDEVAC 1", color = "Blue" },
        Civilian = { name = "DR. HAMID", color = "Yellow" },
        System = { name = "LOGISTICS SYSTEM", color = "Grey" }
    }
}

-- [[ CORE LOGIC: NARRATION & EFFECTS ]]
-- @param char_id string: Key from TomsCargo.Config.Characters
-- @param text string: Message content
-- @param effect_type string: (Optional) "SMOKE_BLUE", "FLARE_RED", "EXPLOSION"
-- @param position POINT_VEC2: (Optional) Location for the effect
function TomsCargo.ProcessMessage(char_id, text, effect_type, position)
    local char = TomsCargo.Config.Characters[char_id] or TomsCargo.Config.Characters.System
    local formattedText = string.format("[%s]: %s", string.upper(char.name), text)
    
    -- Print to Screen (MOOSE)
    MESSAGE:New(formattedText, 15):ToAll()
    
    -- Handle Special Effects
    if effect_type and position then
        if effect_type == "SMOKE_BLUE" then
            COORDINATE:NewFromVec2(position):SmokeBlue()
        elseif effect_type == "FLARE_RED" then
            COORDINATE:NewFromVec2(position):FlareRed()
        elseif effect_type == "EXPLOSION" then
            COORDINATE:NewFromVec2(position):Explosion(50)
        end
    end
    
    TomsCargo.Log("Narrative Flow: " .. char_id .. " -> " .. text)
end

-- [[ CORE LOGIC: DEBUG SYSTEM ]]
function TomsCargo.Log(text)
    local logMsg = string.format("DEBUG [CARGO_TOMS]: %s", text)
    BASE:I(logMsg) -- DCS.log
    if TomsCargo.Config.Debug then
        MESSAGE:New(logMsg, 5):ToAll()
    end
end

-- [[ CORE LOGIC: INTELLIGENT PROGRESSION ENGINE ]]
-- Hierarchy: Program -> Goal -> Task
-- A Goal is complete once all mandatory Tasks are satisfied.

function TomsCargo.AddGoal(id, description)
    table.insert(TomsCargo.ActiveMission.Goals, {
        id = id,
        desc = description,
        status = "PENDING",
        tasks = {}
    })
end

function TomsCargo.AddTask(goal_id, id, description, mandatory)
    for _, goal in ipairs(TomsCargo.ActiveMission.Goals) do
        if goal.id == goal_id then
            table.insert(goal.tasks, {
                id = id,
                desc = description,
                status = "PENDING",
                mandatory = (mandatory == nil and true or mandatory)
            })
            return
        end
    end
end

-- Global Check-and-Verify Heartbeat
function TomsCargo.VerifyEngine()
    if not TomsCargo.Config.ActiveProgram then return end
    
    local activeGoalIndex = TomsCargo.ActiveMission.CurrentGoal
    local goal = TomsCargo.ActiveMission.Goals[activeGoalIndex]
    
    if not goal then return end
    
    local allMandatoryComplete = true
    for _, task in ipairs(goal.tasks) do
        if task.status ~= "COMPLETE" and task.mandatory then
            allMandatoryComplete = false
        end
    end
    
    if allMandatoryComplete and goal.status ~= "COMPLETE" then
        goal.status = "COMPLETE"
        
        -- Calculate Performance Multipliers
        local duration = os.clock() - TomsCargo.ActiveMission.StartTime
        local speedBonus = duration < 300 and 1.5 or 1.0 -- 5 min speed threshold
        local finalReward = 500 * speedBonus * TomsCargo.ActiveMission.SafetyMargin * (TomsCargo.Config.Value / 3)
        
        TomsCargo.Config.Dinars = TomsCargo.Config.Dinars + math.floor(finalReward)
        TomsCargo.ActiveMission.CurrentGoal = activeGoalIndex + 1
        
        TomsCargo.Log("GOAL COMPLETE: " .. goal.desc .. " [Reward: " .. math.floor(finalReward) .. "]")
        TomsCargo.ProcessMessage("HQ", string.format("Mission progress confirmed. Merit awarded: +%d.", math.floor(finalReward/10)))
    end
end

-- [[ CORE LOGIC: REACTIVE FAILURE ENGINE ]]
function TomsCargo.HandleLoss(unit_name, type)
    TomsCargo.ActiveMission.Losses = TomsCargo.ActiveMission.Losses + 1
    TomsCargo.ActiveMission.SafetyMargin = math.max(0.2, TomsCargo.ActiveMission.SafetyMargin - 0.1)
    
    local msg = type == "TROOP" and "WE LOST A MAN! MAN DOWN!" or "CARGO DESTROYED! We're losing the initiative!"
    TomsCargo.ProcessMessage("Field", msg)
    TomsCargo.Subroutines.Theatrics("STRESS", {x=0, y=0}) -- Ambient stress at loss
    
    if TomsCargo.ActiveMission.SafetyMargin < 0.5 then
        TomsCargo.ProcessMessage("HQ", "Toms, your casualty rate is unacceptable. Pull it together or we're scrubbing the AO.")
    end
end

-- Hook Verify into Scheduler
SCHEDULER:New(nil, TomsCargo.VerifyEngine, {}, 2, 2)

-- [[ CORE LOGIC: EVENT HANDLING (The Nervous System) ]]
TomsCargo.EventHandler = EVENTHANDLER:New()
TomsCargo.EventHandler:HandleEvent(EVENTS.Dead)

function TomsCargo.EventHandler:OnEventDead(EventData)
    if not EventData or not EventData.IniGroup then return end
    local groupName = EventData.IniGroup:GetName()
    
    -- Check if this was a vital group for the current mission
    if TomsCargo.VitalGroups[groupName] then
        TomsCargo.Log("VITAL LOSS DETECTED: " .. groupName)
        TomsCargo.HandleLoss(groupName, TomsCargo.VitalGroups[groupName].type)
        
        -- Special Narrative based on type
        if TomsCargo.VitalGroups[groupName].type == "PATIENT" then
            TomsCargo.ProcessMessage("HQ", "OVERLORD to Nightingale! We've lost one of the casualty groups! This is a disaster!")
        elseif TomsCargo.VitalGroups[groupName].type == "CONVOY" then
            TomsCargo.ProcessMessage("HQ", "Logistic transport destroyed. The supply line is broken.")
        end
    end
end

-- Function to register a group as vital
function TomsCargo.RegisterVital(group_name, type_str)
    TomsCargo.VitalGroups[group_name] = { type = type_str }
    TomsCargo.Log("Monitoring vital group: " .. group_name)
end

-- [[ CORE LOGIC: PERSISTENCE (Mission States) ]]
function TomsCargo.SaveProgress()
    local path = "TomsCargo_Save.json" -- Simplified path
    local data = {
        Dinars = TomsCargo.Config.Dinars,
        Value = TomsCargo.Config.Value
    }
    -- Note: IO needs to be de-sanitized for this to work
    -- We will output to DCS.log as a fallback for the Super Script to catch
    TomsCargo.Log("PERSISTENCE_UPDATE: " .. BASE:T(data))
end

-- Schedule periodic save
SCHEDULER:New(nil, TomsCargo.SaveProgress, {}, 300, 300)

-- [[ RADIO MENU SYSTEM (The Super-Menu) ]]
function TomsCargo.InitMenu()
    -- Main Root Menu
    TomsCargo.MenuRoot = MENU_MISSION:New("CARGO COMPONENT (TOMS)")
    
    -- 1. Program Selection
    local progMenu = MENU_MISSION:New("SELECT PROGRAM", TomsCargo.MenuRoot)
    
    local programList = {
        { id = 1, name = "1: The Hospital Run" },
        { id = 2, name = "2: Supply Chain Collapse" },
        { id = 3, name = "3: Behind Enemy Lines" },
        { id = 4, name = "4: Natural Disaster" },
        { id = 5, name = "5: Frontline Resupply" },
        { id = 6, name = "6: Technical Salvage" },
        { id = 7, name = "7: Combined Arms Convoy" },
        { id = 8, name = "8: Night Ops Illumination" }
    }
    
    for _, prog in ipairs(programList) do
        MENU_MISSION_COMMAND:New(prog.name, progMenu, function()
            TomsCargo.StartProgram(prog.id)
        end)
    end
    
    -- 2. Settings & Debug
    local settingsMenu = MENU_MISSION:New("SETTINGS", TomsCargo.MenuRoot)
    
    MENU_MISSION_COMMAND:New("Toggle Debug OSD", settingsMenu, function()
        TomsCargo.Config.Debug = not TomsCargo.Config.Debug
        local status = TomsCargo.Config.Debug and "ENABLED" or "DISABLED"
        TomsCargo.ProcessMessage("System", "Debug Mode: " .. status)
    end)
    
    local scaleMenu = MENU_MISSION:New("Set Complexity (Value)", settingsMenu)
    for i=1, 10 do
        MENU_MISSION_COMMAND:New("Level " .. i, scaleMenu, function()
            TomsCargo.Config.Value = i
            TomsCargo.ProcessMessage("System", "Logistics complexity scaled to level " .. i)
        end)
    end

    -- 3. Technical Demo Palette
    local demoMenu = MENU_MISSION:New("DEMO PALETTE", TomsCargo.MenuRoot)
    
    MENU_MISSION_COMMAND:New("Effect Test: Smoke Blue", demoMenu, function()
        TomsCargo.ProcessMessage("System", "Deploying LZ Signal Smoke.", "SMOKE_BLUE", {x=0, y=0}) -- Placeholder coord
    end)
    
    MENU_MISSION_COMMAND:New("Direct Unit Command: Hammer Go", demoMenu, function()
        TomsCargo.Log("Simulating Command: HAMMER MOVE TO ZONE A")
    end)

    TomsCargo.Log("Radio Menu Initialized.")
    
    -- [[ CTLD EVENT HOOKS OVERRIDE ]]
    -- We hook into the global blue_ctld_helis to add 'Uber-Immersion' narration
    if _G["blue_ctld_helis"] then
        local oldOnTroopsDeployed = blue_ctld_helis.OnAfterTroopsDeployed
        function blue_ctld_helis:OnAfterTroopsDeployed(From, Event, To, Group, Unit, Troops)
            if oldOnTroopsDeployed then oldOnTroopsDeployed(self, From, Event, To, Group, Unit, Troops) end
            
            TomsCargo.SetTaskStatus("REINFORCE", "INSERT", "COMPLETE")
        end
        
        local oldOnTroopsPickedUp = blue_ctld_helis.OnAfterTroopsPickedUp
        function blue_ctld_helis:OnAfterTroopsPickedUp(From, Event, To, Group, Unit, Cargo)
            if oldOnTroopsPickedUp then oldOnTroopsPickedUp(self, From, Event, To, Group, Unit, Cargo) end
            TomsCargo.SetTaskStatus("EVAC", "LOAD", "COMPLETE")
            TomsCargo.SetTaskStatus("REINFORCE", "EXTRACT", "COMPLETE")
        end
        
        local oldOnCratesDropped = blue_ctld_helis.OnAfterCratesDropped
        function blue_ctld_helis:OnAfterCratesDropped(From, Event, To, Group, Unit, Cargotable)
            if oldOnCratesDropped then oldOnCratesDropped(self, From, Event, To, Group, Unit, Cargotable) end
            
            TomsCargo.SetTaskStatus("SUPPLIES", "UNLOAD", "COMPLETE")
            TomsCargo.SetTaskStatus("LOGISTICS", "TRANSFER", "COMPLETE")
            TomsCargo.SetTaskStatus("CARGO", "DEPLOY", "COMPLETE")
            TomsCargo.SetTaskStatus("DELIVERY", "UNLOAD", "COMPLETE")
            TomsCargo.SetTaskStatus("RESUPPLY", "UNLOAD", "COMPLETE")
            TomsCargo.SetTaskStatus("EXTRACTION", "HVC_LOAD", "COMPLETE")
            TomsCargo.SetTaskStatus("REFUEL", "FUEL_UNLOAD", "COMPLETE")
        end
    end
end

-- [[ PROGRAM HANDLER ]]
function TomsCargo.StartProgram(id)
    if TomsCargo.Config.ActiveProgram then
        TomsCargo.ProcessMessage("System", "Another program is already running. Please reset mission to switch.")
        return
    end
    
    TomsCargo.Config.ActiveProgram = id
    TomsCargo.ActiveMission.StartTime = os.clock()
    TomsCargo.ActiveMission.Losses = 0
    TomsCargo.ActiveMission.SafetyMargin = 1.0
    TomsCargo.Log("Starting Program ID: " .. id)
    
    if id == 1 then
        TomsCargo.Programs.HospitalRun.Init()
    elseif id == 2 then
        TomsCargo.Programs.SupplyChain.Init()
    elseif id == 3 then
        TomsCargo.Programs.BehindEnemyLines.Init()
    elseif id == 4 then
        TomsCargo.Programs.NaturalDisaster.Init()
    elseif id == 5 then
        TomsCargo.Programs.FrontlineResupply.Init()
    elseif id == 6 then
        TomsCargo.Programs.TechnicalSalvage.Init()
    elseif id == 7 then
        TomsCargo.Programs.CombinedArmsConvoy.Init()
    elseif id == 8 then
        TomsCargo.Programs.NightOps.Init()
    else
        TomsCargo.ProcessMessage("System", "Program " .. id .. " is currently under development.", "FLARE_RED", {x=0, y=0})
    end
end

-- [[ SUBROUTINE: RANDOMIZED THREATS ]]
-- @param zone_name string: The ME Zone to spawn in
-- @param scale number: 1-10 multiplier for quantity
function TomsCargo.Subroutines.Ambush(zone_name, scale)
    local zone = ZONE:FindByName(zone_name)
    if not zone then return end
    
    local quantity = math.floor(scale * 1.5)
    TomsCargo.Log("Spawning Ambush in " .. zone_name .. " with quantity " .. quantity)
    
    -- Example implementation using MOOSE SPAWN
    -- This assumes templates "RED_AMBUSH_INF" and "RED_AMBUSH_TECH" exist in ME
    for i=1, quantity do
        local template = (i % 2 == 0) and "RED_AMBUSH_INF" or "RED_AMBUSH_TECH"
        SPAWN:New(template):SpawnInZone(zone, true)
    end
end

function TomsCargo.Subroutines.IED(coord, probability)
    if math.random(1, 100) > (probability * 10) then return end
    
    TomsCargo.Log("IED Triggered at coordinate.")
    -- Theatrics: Sound and visual
    TomsCargo.Subroutines.Theatrics("EXPLOSION", coord)
    -- Future: Add damage logic to nearby units
end

-- [[ SUBROUTINE: THEATRICAL EFFECTS ]]
function TomsCargo.Subroutines.Theatrics(type, pos_vec)
    local coord = COORDINATE:NewFromVec2(pos_vec)
    
    if type == "STRESS" then
        -- Simulated firefight: Randomized tracers and small explosions
        for i=1, 10 do
            SCHEDULER:New(nil, function()
                coord:Randomize(50):Explosion(10)
                coord:Randomize(100):FlareRed()
            end, {}, i * 0.5)
        end
    elseif type == "ILLUM_BOMB" then
        coord:FlareWhite()
        TomsCargo.ProcessMessage("System", "Illumination rounds deployed.")
    end
end

-- [[ SUBPROGRAM: PROGRAM 1 - THE HOSPITAL RUN ]]
TomsCargo.Programs.HospitalRun = {}
TomsCargo.Programs.HospitalRun.State = "IDLE"

function TomsCargo.Programs.HospitalRun.Init()
    TomsCargo.ActiveMission.Goals = {}
    TomsCargo.ActiveMission.CurrentGoal = 1
    
    -- Hierarchical Goal Setup
    TomsCargo.AddGoal("SUPPLIES", "Deliver Urgent Medical Supplies")
    TomsCargo.AddTask("SUPPLIES", "LAND", "Land at Hospital Helipad")
    TomsCargo.AddTask("SUPPLIES", "UNLOAD", "Unload Logistics Crates")
    
    TomsCargo.AddGoal("REINFORCE", "Deliver QRF to Hospital Gates")
    TomsCargo.AddTask("REINFORCE", "EXTRACT", "Pick up QRF at Outpost Alpha")
    TomsCargo.AddTask("REINFORCE", "INSERT", "Deploy QRF at Gates")
    
    TomsCargo.AddGoal("EVAC", "Evacuate Wounded to Main Base")
    TomsCargo.AddTask("EVAC", "BOARD", "Load Wounded from LZ")
    TomsCargo.AddTask("EVAC", "RTB", "Land at Main Hospital")
    
    TomsCargo.Log("Prog 1: Intelligent Framework Initialized")
    TomsCargo.ProcessMessage("HQ", "Operation Nightingale is active. Watch your OSD for tasking.")
    
    -- Register units that will trigger penalties if lost
    TomsCargo.RegisterVital("Hospital_LZ_Wounded", "PATIENT")
    TomsCargo.RegisterVital("Outpost_Alpha_QRF", "TROOP")
    
    TomsCargo.Programs.HospitalRun.Monitor()
end

function TomsCargo.Programs.HospitalRun.Monitor()
    -- Proactive Verification Logic specific to Program 1
    SCHEDULER:New(nil, function(scheduler)
        if TomsCargo.Config.ActiveProgram ~= 1 then scheduler:Stop() return end
        
        local playerUnit = UNIT:FindByName("Player_Heli")
        if not playerUnit then return end
        
        -- Verification Logic for Goal 1: SUPPLIES
        if TomsCargo.ActiveMission.CurrentGoal == 1 then
            if playerUnit:InZone("Hospital_LZ") and playerUnit:GetVelocityKNOTS() < 2 then
                TomsCargo.SetTaskStatus("SUPPLIES", "LAND", "COMPLETE")
                -- Note: UNLOAD will be set by the CTLD Event Hook
            end
        end
        
        -- Reactive Check: Is the Hospital LZ secure?
        local hostileGroup = GROUP:FindByName("Hospital_Attackers")
        if hostileGroup and hostileGroup:IsAlive() then
             -- Logic to dynamically add a 'DEFEND' task if context requires it
        end
        
    end, {}, 1, 1)
end

-- Helper to set task status
function TomsCargo.SetTaskStatus(goal_id, task_id, status)
    for _, goal in ipairs(TomsCargo.ActiveMission.Goals) do
        if goal.id == goal_id then
            for _, task in ipairs(goal.tasks) do
                if task.id == task_id and task.status ~= status then
                    task.status = status
                    TomsCargo.Log("Task Updated: " .. task_id .. " -> " .. status)
                    if status == "COMPLETE" then
                         TomsCargo.ProcessMessage("System", "Objective Complete: " .. task.desc)
                    end
                end
            end
        end
    end
end

function TomsCargo.Programs.HospitalRun.StartPhase2()
    TomsCargo.Programs.HospitalRun.State = "TROOP_TRANSPORT"
    TomsCargo.Log("Program 1: TROOP_TRANSPORT")
    
    TomsCargo.ProcessMessage("HQ", "Good work on the supplies. Now, we've got a security team nearby that needs to reinforce the perimeter.")
    TomsCargo.ProcessMessage("HQ", "Extract the QRF from 'Outpost Alpha' and drop them at the hospital front gates.")
    
    -- Trigger Ambush Subroutine randomly during transit
    SCHEDULER:New(nil, function()
        if TomsCargo.Programs.HospitalRun.State == "TROOP_TRANSPORT" then
            TomsCargo.Subroutines.Ambush("Ambush_Zone_1", TomsCargo.Config.Value)
            TomsCargo.ProcessMessage("Field", "CONTACT! We're taking fire from the buildings east of the hospital!")
        end
    end, {}, 30)
    
    -- Monitor for Troop Drop
    SCHEDULER:New(nil, function(scheduler)
        local playerUnit = UNIT:FindByName("Player_Heli")
        if playerUnit and playerUnit:InZone("Hospital_Gates") and playerUnit:GetVelocityKNOTS() < 5 then
            TomsCargo.ProcessMessage("Field", "Reinforcements out! We're moving to the perimeter.")
            scheduler:Stop()
            TomsCargo.Programs.HospitalRun.StartPhase3()
        end
    end, {}, 1, 1)
end

function TomsCargo.Programs.HospitalRun.StartPhase3()
    TomsCargo.Programs.HospitalRun.State = "CASUALTY_EVAC"
    TomsCargo.Log("Program 1: CASUALTY_EVAC")
    
    TomsCargo.ProcessMessage("Medical", "Pilot, the stretcher teams are moving! We have three RED priority casualties. They won't last another 20 minutes.")
    TomsCargo.ProcessMessage("HQ", "Toms, you are their only chance. Get them to the CVN or the Main Base Hospital. Fly like a demon.")
    
    -- Theatrics: Ambient tracers from the city
    TomsCargo.Subroutines.Theatrics("STRESS", {x=2000, y=2000})
    
    -- Final Stage: Return to Base (Expects ME Zone "Main_Base_Landing")
    SCHEDULER:New(nil, function(scheduler)
        local playerUnit = UNIT:FindByName("Player_Heli")
        if playerUnit and (playerUnit:InZone("Main_Base_Landing") or playerUnit:IsOnGround()) and playerUnit:GetVelocityKNOTS() < 5 then
            if playerUnit:InZone("Main_Base_Landing") then
                TomsCargo.ProcessMessage("HQ", "Touchdown confirmed. Medical teams are intercepting. Great work today, Nightingale.")
                TomsCargo.Programs.HospitalRun.State = "COMPLETE"
                TomsCargo.Config.Dinars = TomsCargo.Config.Dinars + 2500 -- High reward for life saving
                TomsCargo.ProcessMessage("System", "MISSION SUCCESS: Nightingale. Reward: 2,500 Dinars plus 500 Merit.")
                TomsCargo.Subroutines.Theatrics("ILLUM_BOMB", playerUnit:GetCoordinate():GetVec2()) -- Victory flare
                scheduler:Stop()
            end
        end
    end, {}, 1, 1)
end

-- [[ SUBPROGRAM: PROGRAM 2 - SUPPLY CHAIN COLLAPSE ]]
TomsCargo.Programs.SupplyChain = {}
TomsCargo.Programs.SupplyChain.State = "IDLE"

function TomsCargo.Programs.SupplyChain.Init()
    TomsCargo.ActiveMission.Goals = {}
    TomsCargo.ActiveMission.CurrentGoal = 1
    
    TomsCargo.AddGoal("CLEAR", "Clear Roadblock at Wadi-Al-Sur")
    TomsCargo.AddTask("CLEAR", "CA_CMD", "Command Hammer Units to Contact")
    TomsCargo.AddTask("CLEAR", "NEUTRALIZE", "Eliminate Hostiles at Block")
    
    TomsCargo.AddGoal("LOGISTICS", "Heavy Equipment Transfer")
    TomsCargo.AddTask("LOGISTICS", "C130_MEET", "Meet C-130J at Al-Sur Strip")
    TomsCargo.AddTask("LOGISTICS", "TRANSFER", "Load Heavy Component")
    
    TomsCargo.AddGoal("DELIVERY", "Resupply FOB Hammer")
    TomsCargo.AddTask("DELIVERY", "ARRIVE", "Deliver Component to FOB")
    
    TomsCargo.Log("Prog 2: Intelligent Framework Initialized")
    TomsCargo.ProcessMessage("HQ", "The Wadi-Al-Sur highway is blocked. Hammer units are standing by for your command.")
    TomsCargo.Programs.SupplyChain.Monitor()
end

function TomsCargo.Programs.SupplyChain.Monitor()
    SCHEDULER:New(nil, function(scheduler)
        if TomsCargo.Config.ActiveProgram ~= 2 then scheduler:Stop() return end
        
        local playerUnit = UNIT:FindByName("Player_Heli")
        if not playerUnit then return end
        
        -- Goal: CLEAR
        if TomsCargo.ActiveMission.CurrentGoal == 1 then
            local enemyGroup = GROUP:FindByName("Roadblock_Insurgents")
            if not enemyGroup or not enemyGroup:IsAlive() then
                TomsCargo.SetTaskStatus("CLEAR", "NEUTRALIZE", "COMPLETE")
                TomsCargo.SetTaskStatus("CLEAR", "CA_CMD", "COMPLETE") -- Assuming actioned if enemy dead
            end
        end
        
        -- Goal: LOGISTICS
        if TomsCargo.ActiveMission.CurrentGoal == 2 then
            local herc = UNIT:FindByName("Herc_1")
            if herc and playerUnit:GetCoordinate():GetDistance(herc:GetCoordinate()) < 100 then
                TomsCargo.SetTaskStatus("LOGISTICS", "C130_MEET", "COMPLETE")
            end
        end
        
        -- Goal: DELIVERY
        if TomsCargo.ActiveMission.CurrentGoal == 3 then
            if playerUnit:InZone("FOB_Hammer_Entry") and playerUnit:GetVelocityKNOTS() < 5 then
                TomsCargo.SetTaskStatus("DELIVERY", "ARRIVE", "COMPLETE")
            end
        end
    end, {}, 2, 2)
end

-- [[ SUBPROGRAM: PROGRAM 3 - BEHIND ENEMY LINES ]]
TomsCargo.Programs.BehindEnemyLines = {}
TomsCargo.Programs.BehindEnemyLines.State = "IDLE"

function TomsCargo.Programs.BehindEnemyLines.Init()
    TomsCargo.ActiveMission.Goals = {}
    TomsCargo.ActiveMission.CurrentGoal = 1
    
    TomsCargo.AddGoal("INFIL", "Covert Infiltration")
    TomsCargo.AddTask("INFIL", "LOW_FLY", "Maintain Altitude < 300ft AGL")
    TomsCargo.AddTask("INFIL", "LZ_REACH", "Reach SOF Drop Zone undetected")
    
    TomsCargo.AddGoal("CARGO", "Specialized Equipment Drop")
    TomsCargo.AddTask("CARGO", "DEPLOY", "Unload 'Whisper' Package")
    
    TomsCargo.AddGoal("EXFIL", "Safe Extraction to Base")
    TomsCargo.AddTask("EXFIL", "RTB", "Return to Main Base Landing Zone")
    
    TomsCargo.Log("Prog 3: Intelligent Framework Initialized")
    TomsCargo.ProcessMessage("HQ", "Ghost Rider, your orders are clear. Stay low, stay quiet.")
    TomsCargo.Programs.BehindEnemyLines.Monitor()
end

function TomsCargo.Programs.BehindEnemyLines.Monitor()
    SCHEDULER:New(nil, function(scheduler)
        if TomsCargo.Config.ActiveProgram ~= 3 then scheduler:Stop() return end
        
        local playerUnit = UNIT:FindByName("Player_Heli")
        if not playerUnit then return end
        
        -- Stealth Check (Always active for Program 3)
        if playerUnit:GetAltitude() > 300 then
            TomsCargo.ProcessMessage("HQ", "Ghost Rider, you're high! ELINT is lighting up. GET DOWN!")
            TomsCargo.Subroutines.Theatrics("STRESS", playerUnit:GetCoordinate():GetVec2())
        else
            TomsCargo.SetTaskStatus("INFIL", "LOW_FLY", "COMPLETE")
        end
        
        -- Goal: INFIL
        if TomsCargo.ActiveMission.CurrentGoal == 1 then
            if playerUnit:InZone("SOF_Drop_Zone") then
                TomsCargo.SetTaskStatus("INFIL", "LZ_REACH", "COMPLETE")
            end
        end
        
        -- Goal: EXFIL
        if TomsCargo.ActiveMission.CurrentGoal == 3 then
            if playerUnit:InZone("Main_Base_Landing") then
                TomsCargo.SetTaskStatus("EXFIL", "RTB", "COMPLETE")
            end
        end
    end, {}, 2, 2)
end

-- [[ SUBPROGRAM: PROGRAM 4 - NATURAL DISASTER (NGO) ]]
TomsCargo.Programs.NaturalDisaster = {}
TomsCargo.Programs.NaturalDisaster.State = "IDLE"

function TomsCargo.Programs.NaturalDisaster.Init()
    TomsCargo.ActiveMission.Goals = {}
    TomsCargo.ActiveMission.CurrentGoal = 1
    
    TomsCargo.AddGoal("DELIVERY", "NGO Humanitarian Relief")
    TomsCargo.AddTask("DELIVERY", "URBAN_LAND", "Precision Landing in Urban Courtyard")
    TomsCargo.AddTask("DELIVERY", "UNLOAD", "Unload Food & Shelter Kits")
    
    TomsCargo.AddGoal("EVAC", "Civilian Evacuation")
    TomsCargo.AddTask("EVAC", "LOAD", "Load Non-Combatants from City")
    TomsCargo.AddTask("EVAC", "RC_LAND", "Deliver Evacuees to Red Cross Base")
    
    TomsCargo.Log("Prog 4: Intelligent Framework Initialized")
    TomsCargo.ProcessMessage("HQ", "Humanitarian crisis in sector North. Civilians are counting on you.")
    TomsCargo.Programs.NaturalDisaster.Monitor()
end

function TomsCargo.Programs.NaturalDisaster.Monitor()
    SCHEDULER:New(nil, function(scheduler)
        if TomsCargo.Config.ActiveProgram ~= 4 then scheduler:Stop() return end
        
        local playerUnit = UNIT:FindByName("Player_Heli")
        if not playerUnit then return end
        
        -- Goal: DELIVERY
        if TomsCargo.ActiveMission.CurrentGoal == 1 then
            if playerUnit:InZone("Urban_LZ_1") and playerUnit:GetVelocityKNOTS() < 2 then
                TomsCargo.SetTaskStatus("DELIVERY", "URBAN_LAND", "COMPLETE")
            end
        end
        
        -- Goal: EVAC
        if TomsCargo.ActiveMission.CurrentGoal == 2 then
            if playerUnit:InZone("Red_Cross_Base") and playerUnit:GetVelocityKNOTS() < 5 then
                TomsCargo.SetTaskStatus("EVAC", "RC_LAND", "COMPLETE")
            end
        end
    end, {}, 2, 2)
end

-- [[ SUBPROGRAM: PROGRAM 5 - FRONTLINE RESUPPLY ]]
TomsCargo.Programs.FrontlineResupply = {}
TomsCargo.Programs.FrontlineResupply.State = "IDLE"

function TomsCargo.Programs.FrontlineResupply.Init()
    TomsCargo.ActiveMission.Goals = {}
    TomsCargo.ActiveMission.CurrentGoal = 1
    
    TomsCargo.AddGoal("RESUPPLY", "Hot LZ Ammo Delivery")
    TomsCargo.AddTask("RESUPPLY", "STABLE_HOVER", "Maintain Hover < 50ft at Ridge")
    TomsCargo.AddTask("RESUPPLY", "UNLOAD", "Secure Ammo Crates")
    
    TomsCargo.AddGoal("RECOVERY", "Damage Assessment")
    TomsCargo.AddTask("RECOVERY", "RTB", "Return to Main Base for Inspection")
    
    TomsCargo.Log("Prog 5: Intelligent Framework Initialized")
    TomsCargo.ProcessMessage("HQ", "Ammo is black on the ridge. Get in there, Nightingale.")
    TomsCargo.Programs.FrontlineResupply.Monitor()
end

function TomsCargo.Programs.FrontlineResupply.Monitor()
    SCHEDULER:New(nil, function(scheduler)
        if TomsCargo.Config.ActiveProgram ~= 5 then scheduler:Stop() return end
        
        local playerUnit = UNIT:FindByName("Player_Heli")
        if not playerUnit then return end
        
        -- Goal: RESUPPLY
        if TomsCargo.ActiveMission.CurrentGoal == 1 then
            if playerUnit:InZone("Frontline_Ridge") and playerUnit:GetAltitude() < 50 and playerUnit:GetVelocityKNOTS() < 10 then
                TomsCargo.SetTaskStatus("RESUPPLY", "STABLE_HOVER", "COMPLETE")
                TomsCargo.Subroutines.Theatrics("STRESS", playerUnit:GetCoordinate():GetVec2())
            end
        end
        
        -- Goal: RECOVERY
        if TomsCargo.ActiveMission.CurrentGoal == 2 then
             if playerUnit:InZone("Main_Base_Landing") then
                TomsCargo.SetTaskStatus("RECOVERY", "RTB", "COMPLETE")
            end
        end
    end, {}, 2, 2)
end

-- [[ SUBPROGRAM: PROGRAM 6 - TECHNICAL SALVAGE ]]
TomsCargo.Programs.TechnicalSalvage = {}
TomsCargo.Programs.TechnicalSalvage.State = "IDLE"

function TomsCargo.Programs.TechnicalSalvage.Init()
    TomsCargo.ActiveMission.Goals = {}
    TomsCargo.ActiveMission.CurrentGoal = 1
    
    TomsCargo.AddGoal("RECOVERY", "Crash Site Recovery Operation")
    TomsCargo.AddTask("RECOVERY", "ARRIVE", "Reach Crash Site")
    TomsCargo.AddTask("RECOVERY", "HOLD", "Hold Position during Hacking")
    
    TomsCargo.AddGoal("EXTRACTION", "Extract experimental hardware")
    TomsCargo.AddTask("EXTRACTION", "HVC_LOAD", "Load 'The Box'")
    TomsCargo.AddTask("EXTRACTION", "RTB", "Return to Carrier")
    
    TomsCargo.Log("Prog 6: Intelligent Framework Initialized")
    TomsCargo.ProcessMessage("HQ", "The drone's tech is too sensitive to fall into enemy hands. Recover 'The Box'.")
    TomsCargo.Programs.TechnicalSalvage.Monitor()
end

function TomsCargo.Programs.TechnicalSalvage.Monitor()
    SCHEDULER:New(nil, function(scheduler)
        if TomsCargo.Config.ActiveProgram ~= 6 then scheduler:Stop() return end
        
        local playerUnit = UNIT:FindByName("Player_Heli")
        if not playerUnit then return end
        
        -- Goal: RECOVERY
        if TomsCargo.ActiveMission.CurrentGoal == 1 then
             local crashCoord = COORDINATE:NewFromVec2({x=5000, y=5000})
             if playerUnit:GetCoordinate():GetDistance(crashCoord) < 500 then
                TomsCargo.SetTaskStatus("RECOVERY", "ARRIVE", "COMPLETE")
                -- Timer for HOLD task
                SCHEDULER:New(nil, function() 
                   TomsCargo.SetTaskStatus("RECOVERY", "HOLD", "COMPLETE")
                end, {}, 30)
             end
        end
        
        -- Goal: EXTRACTION
        if TomsCargo.ActiveMission.CurrentGoal == 2 then
            if playerUnit:InZone("Carrier_Deck") then
                TomsCargo.SetTaskStatus("EXTRACTION", "RTB", "COMPLETE")
            end
        end
    end, {}, 2, 2)
end

-- [[ SUBPROGRAM: PROGRAM 7 - COMBINED ARMS CONVOY ]]
TomsCargo.Programs.CombinedArmsConvoy = {}
TomsCargo.Programs.CombinedArmsConvoy.State = "IDLE"

function TomsCargo.Programs.CombinedArmsConvoy.Init()
    TomsCargo.ActiveMission.Goals = {}
    TomsCargo.ActiveMission.CurrentGoal = 1
    
    TomsCargo.AddGoal("ESCORT", "Convoy Protection")
    TomsCargo.AddTask("ESCORT", "IED_CLEAR", "Identify and Avoid IED Triggers")
    TomsCargo.AddTask("ESCORT", "CONVOY_LIVE", "Ensure Convoy Survival")
    
    TomsCargo.AddGoal("ARRIVAL", "FOB Hammer Insertion")
    TomsCargo.AddTask("ARRIVAL", "FOB_REACH", "Convoy Reaches FOB Gates")
    
    TomsCargo.Log("Prog 7: Intelligent Framework Initialized")
    TomsCargo.ProcessMessage("HQ", "Escort that convoy. We need those parts at Hammer.")
    
    -- Register Convoy as Vital
    TomsCargo.RegisterVital("Blue_Convoy_1", "CONVOY")
    
    TomsCargo.Programs.CombinedArmsConvoy.Monitor()
end

function TomsCargo.Programs.CombinedArmsConvoy.Monitor()
    SCHEDULER:New(nil, function(scheduler)
        if TomsCargo.Config.ActiveProgram ~= 7 then scheduler:Stop() return end
        
        local convoy = GROUP:FindByName("Blue_Convoy_1")
        if not convoy or not convoy:IsAlive() then
             TomsCargo.AddTask(TomsCargo.ActiveMission.Goals[1].id, "FAILURE", "Mission Canceled: Convoy Lost", true)
             TomsCargo.ProcessMessage("HQ", "Convoy eliminated. Report for debrief.")
             scheduler:Stop()
             return 
        end
        
        TomsCargo.SetTaskStatus("ESCORT", "CONVOY_LIVE", "COMPLETE") -- Continuous update while alive
        
        -- Goal: ARRIVAL
        if TomsCargo.ActiveMission.CurrentGoal == 2 then
            if convoy:InZone("FOB_Hammer_Entry") then
                TomsCargo.SetTaskStatus("ARRIVAL", "FOB_REACH", "COMPLETE")
            end
        end
    end, {}, 5, 5)
end

-- [[ SUBPROGRAM: PROGRAM 8 - NIGHT OPS ILLUMINATION ]]
TomsCargo.Programs.NightOps = {}
TomsCargo.Programs.NightOps.State = "IDLE"

function TomsCargo.Programs.NightOps.Init()
    TomsCargo.ActiveMission.Goals = {}
    TomsCargo.ActiveMission.CurrentGoal = 1
    
    TomsCargo.AddGoal("ILLUM", "Night Vision Tactics")
    TomsCargo.AddTask("ILLUM", "LIGHT_SIGNAL", "Deploy Illumination at Point Dark")
    TomsCargo.AddTask("ILLUM", "PRECISE_LAND", "Land in Darkened LZ")
    
    TomsCargo.AddGoal("REFUEL", "Generator Resupply")
    TomsCargo.AddTask("REFUEL", "FUEL_UNLOAD", "Unload Fuel Bladders")
    
    TomsCargo.Log("Prog 8: Intelligent Framework Initialized")
    TomsCargo.ProcessMessage("HQ", "Ops-Night. Use your flares, Toms. You're flying blind.")
    TomsCargo.Programs.NightOps.Monitor()
end

function TomsCargo.Programs.NightOps.Monitor()
    SCHEDULER:New(nil, function(scheduler)
        if TomsCargo.Config.ActiveProgram ~= 8 then scheduler:Stop() return end
        
        local playerUnit = UNIT:FindByName("Player_Heli")
        if not playerUnit then return end
        
        -- Goal: ILLUM
        if TomsCargo.ActiveMission.CurrentGoal == 1 then
             if playerUnit:InZone("Point_Dark_LZ") and playerUnit:GetVelocityKNOTS() < 5 then
                 TomsCargo.SetTaskStatus("ILLUM", "PRECISE_LAND", "COMPLETE")
             end
        end
    end, {}, 2, 2)
end

-- [[ DEBUG OSD SYSTEM ]]
function TomsCargo.UpdateOSD()
    if not TomsCargo.Config.Debug then return end
    
    local activeGoalIndex = TomsCargo.ActiveMission.CurrentGoal
    local goal = TomsCargo.ActiveMission.Goals[activeGoalIndex]
    local goalProgress = goal and string.format("Current Goal: %s [%s]", goal.desc, goal.status) or "No Active Goal"
    
    local taskList = ""
    if goal then
        for _, t in ipairs(goal.tasks) do
            local sym = (t.status == "COMPLETE" and "[X]" or "[ ]")
            taskList = taskList .. "\n  " .. sym .. " " .. t.desc
        end
    end

    local osdText = string.format(
        "--- CARGO INTELLIGENCE OSD ---\n" ..
        "Program: %s\n" ..
        "%s%s\n" ..
        "Value: %d | Economy: %d\n" ..
        "Safety: %.1f | Duration: %d s\n" ..
        "-----------------------",
        TomsCargo.Config.ActiveProgram or "NONE",
        goalProgress,
        taskList,
        TomsCargo.Config.Value,
        TomsCargo.Config.Dinars,
        TomsCargo.ActiveMission.SafetyMargin,
        (TomsCargo.Config.ActiveProgram and (os.clock() - TomsCargo.ActiveMission.StartTime) or 0)
    )
    
    MESSAGE:New(osdText, 1, "DEBUG"):ToAll()
end

-- Schedule OSD Update
SCHEDULER:New(nil, TomsCargo.UpdateOSD, {}, 1, 1)

-- [[ ENTRY POINT ]]
function TomsCargo.Start()
    TomsCargo.InitMenu()
    TomsCargo.ProcessMessage("HQ", "Cargo Logistics Terminal Online. Select a program from the F10 menu.")
    BASE:I("CARGO COMPONENT (TOMS) STARTED")
end

TomsCargo.Start() -- Call in ME Trigger
