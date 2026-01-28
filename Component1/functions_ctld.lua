-- trigger.action.outText('Running CTLD TEST ', 10)
--[[
-- Setting up CTLD, CSAR, HERC and FAT COW Functionality:
-- Possibly expanding to Custom FARP Functions by SomethingFresh <3

]]
-- ********************************************************************************************************************************************************************************
    -- Jester's CTLD Remix
-- ********************************************************************************************************************************************************************************

 local chosen_coalition = "blue"
 -- Instantiate and start a CTLD for the blue side, using helicopter groups named "Helicargo" and alias "Lufttransportbrigade I"
 --[[]]
 local blue_ctld_helis = CTLD:New(coalition.side.BLUE,{
  "TEST",
  "SpyBall",
  "Sovietski",
  "Tsar",
  "Putin",
  "Spectre",
  "Huey",
  "Hook",
  "Cargo",
  "Heavy",
  "HeavyLift",
  "BigBird",
  --
  "Ahmed",
  "Pietrov",
  "Paul",
  "Jester",
  "Player",
  "Player1",
  --
  "CSAR",
  "helicargo",
  "MEDEVAC",
  "transport",
  --
  "SA342Mistral", 
  "SA342L",
  "SA342M",
  "SA342Minigun",
  "UH-1H",
  "Mi-8MT",
  "Mi-8MTV2",
  "Ka-50",
  "Mi-24P",
  "Mi-24V",
  "C-130J-30",
  "UH-60L",
  "UH-UH-60L_DAP",
  "AH-64D_BLK_II",
  "MH-60R",
  "SH-60B",
  "Bronco-OV-10A",
  "OH-6A",
  "OH58D",
  "C-130J-30",
  "CH-47Fbl1"
  },"Blue Transport")


-- ********************************************************************************************************************************************************************************
-- Asset Customization:
-- ********************************************************************************************************************************************************************************
--[[
  -- CATEGORIES:
          VEHICLE     = "Vehicle",      -- #string vehicles
          TROOPS      = "Troops",       -- #string troops
          FOB         = "FOB",          -- #string FOB
          CRATE       = "Crate",        -- #string crate
          REPAIR      = "Repair",       -- #string repair
          ENGINEERS   = "Engineers",    -- #string engineers
          STATIC      = "Static",       -- #string statics
          GCLOADABLE  = "GC_Loadable",  -- #string dynamiccargo

  -- NOTICE:  WEIGHT COMPROMISE!
      -- Humves (Realistic weight 10,500-12,500lb === 4500kg+  ...  devided by two that's 2250kg each crate) - so we're DESTROYING realism to fit into 3 classes of heli:
        -- Light    :   Not much more than ammo crates, building supplies, liquids, etc
        -- Standard :   Lifts up to 700kg or 750 at a push
        -- Medium   :   Lifts around 3000 kilos
        -- Heavy    :   Lifts 8000 and up (Chinooks and Hercules)
        -- Super    :   Lifts 20,000 even:  Herc Only

    --   blue_ctld_helis:AddCratesCargo("Humvee",{"Humvee"},CTLD_CARGO.Enum.VEHICLE,2)
   -- if you want to add weight to your Heli, crates can have a weight in kg **per crate**. Fly carefully.
    --   blue_ctld_helis:AddCratesCargo("Humvee",{"Humvee"},CTLD_CARGO.Enum.VEHICLE,2,2775)
   -- if you want to limit your stock, add a number (here: 10) as parameter after weight. No parameter / nil means unlimited stock.
    --   blue_ctld_helis:AddCratesCargo("Humvee",{"Humvee"},CTLD_CARGO.Enum.VEHICLE,2,2775,10)

   -- EXAMPLE:   
        blue_ctld_helis:AddCratesCargo("Humvee",     {"Humvee"},      CTLD_CARGO.Enum.VEHICLE,   2,            2775,             10,        'Base-HQ'  )
                Parameters:    'MenuName',   {'groupNames'},  CTLD_Type,                 cratesNum,    weightPerCrate,   Stock,     LocationLimitedByZone 
]]
-- ********************************************************************************************************************************************************************************
  -- Asset Location Restrictions!    <--- Nice!
    -- additionally, you can limit **where** the stock is available (one location only!) - this one is available in a zone called "Vehicle Store".
    -- blue_ctld_helis:AddCratesCargo("Humvee",{"Humvee"},CTLD_CARGO.Enum.VEHICLE,2,2775,10,nil,nil,"Vehicle Store")
-- ********************************************************************************************************************************************************************************

-- ********************************************************************************************************************************************************************************
-- Asset Customization: TROOPS GROUPS:
-- ********************************************************************************************************************************************************************************
--[[
  -- add infantry unit called "Anti-Tank Small" using template "ATS", of type TROOP with size 3
   -- infantry units will be loaded directly from LOAD zones into the heli (matching number of free seats needed)
   -- blue_ctld_helis:AddTroopsCargo("Anti-Tank Small",{"ATS"},CTLD_CARGO.Enum.TROOPS,3)
   -- if you want to add weight to your Heli, troops can have a weight in kg **per person**. Currently no max weight checked. Fly carefully.
      EXAMPLE:   
          blue_ctld_helis:AddCratesCargo("Humvee",     {"Humvee"},      CTLD_CARGO.Enum.VEHICLE,   2,            2775,             10,        'Base-HQ'  )
                  Parameters:    'MenuName',   {'groupNames'},  CTLD_Type,                 troopsNum,    weightPerDude,    Stock,     LocationLimitedByZone 
]]

--[[
      -- Presentation of Tech Tree:
          -- (FYI) Menus can be 30 Chars Across!

    -- PRESENT:  CORE & SUPPLY

        [Commanders]
           -> C02: Health:  89%
           -> C03: Health:  50%
           -> C05: Health: 100%
           -> C12: Health: 100%
           -> C14: Health:  64%    
        [Supply]
          ¬ 120,304         +46
          ¬ 4x Supply Facs   OK  
        [Logistics]
           -> C05:  Lvl I
             |Res:| A | F | R |
                  | 4 | 2 | 1 |
             |Mat:| C | W | P |
                  | 1 | 2 | 0 |
           -> C02:  Lvl I
             |Res:| A | F | R |
                  | 2 | 1 | 1 |
             |Mat:| C | W | P |
                  | 1 | 1 | 0 |
        [Radar]
             | Radar Stns  [ 1]
             | Intel Camps [ 4]
             | Dones       [ 2]
             | AEWACS      [ 1]

    -- PRESENT:  MOBILE FORCES

        [Barracks]
           -> C14:      Lvl   I    
              - Build: 2     8m
              - Health:     64%
           -> C05:      Lvl III    
              - Build:        0
              - Health:    100%
           -> C02:      Lvl III   
              - Build:        0
              - Health:    100%
        [Armour Depot]
           -> C05:      Lvl III    
              - Build:        0
              - Health:    100%
        [War Factory]
           -> C14:      Lvl   I    
              - Build: 2     8m
              - Health:     64%
           -> C02:      Lvl III   
              - Build:        0
              - Health:    100%
        [Support Foundry]
           -> C02:      Lvl III   
              - Build: 2    12m
              - Health:    100%

    -- PRESENT:  COMBINED FORCES

        [Air Base]
           -> C04:      Lvl III   
              - Build: 2    12m
              - Health:    100%
        [Naval Base]
           -> C04:      Lvl  II   
              - Build: 2    18m
              - Health:     98%
        [Combined]
           -> 
        [Allied Support]
          - AirStrike     Ready
          - DroneSwarm    Ready
          - OrbitalStrike Ready
]]

-- Asset Customization: BASIC TROOPS ********************************************************************************************************************************************

    -- Asset Customization: TROOPS GROUPS: Command Group
        blue_ctld_helis:AddTroopsCargo("Command Group",               {"Blue Six"}, CTLD_CARGO.Enum.TROOPS,6,  140,  nil, "Command",           nil,    "Base-HQ")

    -- Asset Customization: TROOPS GROUPS: Standard Troops
        blue_ctld_helis:AddTroopsCargo("Light Infantry Brick",        {"Blue LIG1"},CTLD_CARGO.Enum.TROOPS,4,  120, nil, "Light Infantry",    nil,    "Base-HQ")
        blue_ctld_helis:AddTroopsCargo("Light Infantry Section",      {"Blue LIG2"},CTLD_CARGO.Enum.TROOPS,8,  120, nil, "Light Infantry",    nil,    "Base-HQ")
        blue_ctld_helis:AddTroopsCargo("Light Infantry Platoon",      {"Blue LIG3"},CTLD_CARGO.Enum.TROOPS,16, 120, nil, "Light Infantry",    nil,    "Base-HQ")
      -- Asset Customization: TROOPS GROUPS: AT Troops
        blue_ctld_helis:AddTroopsCargo("Anti-Tank Brick",             {"Blue ATG1"},CTLD_CARGO.Enum.TROOPS,4,  140, nil, "AT Infantry",       nil,    "Barracks")
        blue_ctld_helis:AddTroopsCargo("Anti-Tank Section",           {"Blue ATG2"},CTLD_CARGO.Enum.TROOPS,8,  140, nil, "AT Infantry",       nil,    "Barracks")
        blue_ctld_helis:AddTroopsCargo("Anti-Tank Platoon",           {"Blue ATG3"},CTLD_CARGO.Enum.TROOPS,16, 140, nil, "AT Infantry",       nil,    "Barracks")
      -- Asset Customization: TROOPS GROUPS: AA Troops
        blue_ctld_helis:AddTroopsCargo("Anti-Air Brick",              {"Blue AAG1"},CTLD_CARGO.Enum.TROOPS,4,  140, nil, "AA Infantry",       nil,    "Barracks")
        blue_ctld_helis:AddTroopsCargo("Anti-Air Section",            {"Blue AAG2"},CTLD_CARGO.Enum.TROOPS,8,  140, nil, "AA Infantry",       nil,    "Barracks")
      -- Asset Customization: MORTAR SUPPORT PAIR
        blue_ctld_helis:AddTroopsCargo("Mortar Pair",                 {"Blue MOR1"},CTLD_CARGO.Enum.TROOPS,4,  150, nil, "Artillery",         nil,    "Barracks")
      -- Asset Customization: TROOPS GROUPS: Engineer Troops
        -- add an engineers unit called "Wrenches" using template "Engineers", of type ENGINEERS with size 2. Engineers can be loaded, dropped and extracted like troops. 
        blue_ctld_helis:AddTroopsCargo("Mechanic Crew",               {"Blue Engineers"},CTLD_CARGO.Enum.ENGINEERS,5,  130, nil,  "Command",  nil,    "Base-HQ") -- #toDo: We want to CHANGE THIS to reflect teams who can FIX AIRCRAFT!
        blue_ctld_helis:AddTroopsCargo("Construction Crew",           {"Blue Builders"} ,CTLD_CARGO.Enum.ENGINEERS,5,  130, nil,  "Command",  nil,    "Base-HQ") --        THIS will instead be what move around building things!
        blue_ctld_helis.EngineerSearch = 2000 -- teams will search for crates in this radius.

  -- Asset Customization: ADVANCED TROOPS *****************************************************************************************************************************************

    -- These can ONLY be built at the BARRACKS:   In zone 'Blue Barracks'
    -- Asset Customization: TROOPS GROUPS: Heavy Troops
      blue_ctld_helis:AddTroopsCargo("Heavy Infantry Brick",        {"Blue HIG1"},CTLD_CARGO.Enum.TROOPS,4,  140, nil, 'Heavy Infantry',    nil,    "Barracks")
      blue_ctld_helis:AddTroopsCargo("Heavy Infantry Section",      {"Blue HIG2"},CTLD_CARGO.Enum.TROOPS,8,  140, nil, 'Heavy Infantry',    nil,    "Barracks")
      blue_ctld_helis:AddTroopsCargo("Heavy Infantry Platoon",      {"Blue HIG3"},CTLD_CARGO.Enum.TROOPS,16, 140, nil, 'Heavy Infantry',    nil,    "Barracks")
    -- Asset Customization: TROOPS GROUPS: Specialized
      blue_ctld_helis:AddTroopsCargo("Sniper Team",                 {"Blue SNI1"},CTLD_CARGO.Enum.TROOPS,2,  160, nil, 'Specialized Unit',  nil,    "Barracks") -- Sniper & Spotter
      blue_ctld_helis:AddTroopsCargo("Javlin Team",                 {"Blue JAV1"},CTLD_CARGO.Enum.TROOPS,4,  160, nil, 'Specialized Unit',  nil,    "Barracks") -- CH Javlin Team
      blue_ctld_helis:AddTroopsCargo("SF Team",                     {"Blue SFO1"},CTLD_CARGO.Enum.TROOPS,5,  160, nil, 'Specialized Unit',  nil,    "Barracks") -- SAS Operators (Invisible)
      blue_ctld_helis:AddTroopsCargo("Pathfinders",                 {"Blue REC1"},CTLD_CARGO.Enum.TROOPS,2,  160, nil, 'Specialized Unit',  nil,    "Barracks") -- Recon Team (Invisible)
    -- Asset Customization: MORTAR TEAM
      blue_ctld_helis:AddTroopsCargo("Mortar Team",                 {"Blue MOR2"},CTLD_CARGO.Enum.TROOPS,8,  150, nil, 'Artillery',         nil,    "Barracks") --- 4 mortars, 8 men!

-- ********************************************************************************************************************************************************************************
-- Asset Customization: VEHICLES GROUPS:
-- ********************************************************************************************************************************************************************************
--[[
   -- add vehicle called "Humvee" using template "Humvee", of type VEHICLE, size 2, i.e. needs two crates to be build
   -- vehicles and FOB will be spawned as crates in a LOAD zone first. Once transported to DROP zones, they can be build into the objects
      EXAMPLE:   
          blue_ctld_helis:AddCratesCargo("Humvee",     {"Humvee"},      CTLD_CARGO.Enum.VEHICLE,   2,            2775,             10,        'Base-HQ'  )
                  Parameters:    'MenuName',   {'groupNames'},  CTLD_Type,                 cratesNum,    weightPerCrate,   Stock,     LocationLimitedByZone --> #toDo: does this work for vics?)

      EXAMPLE B:
          blue_ctld_helis:AddCratesCargo(Name, Templates, Type, NoCrates, PerCrateMass, Stock, SubCategory, DontShowInMenu, Location, UnitTypes, Category, TypeName, ShapeName)
]]

-- Asset Customization: BASIC VEHICLES ******************************************************************************************************************************************

    -- Asset Customization: LIGHT SKINNED VEHICLES  *****************************************************************************************************************************

      -- These we start off with:  Base HQ, all Logistics Zones and all FOBs can create them.
          -- Command Group
      blue_ctld_helis:AddCratesCargo("Command Vehicle",         {"Blue Eagle"},            CTLD_CARGO.Enum.VEHICLE,    1,    1200,    nil,    'Command',   nil,  'Base-HQ', nil, 'Command') -- Unarmed Command Vic (LUV Land Rover)
          -- Light-Skinned Vehicles, Light AD and Basic Cargo
      blue_ctld_helis:AddCratesCargo("TechniLux",               {"Blue Technical"},        CTLD_CARGO.Enum.VEHICLE,    1,    1000,    nil,    'Motorized', nil,  'Base-HQ', nil, 'Light Vehicles') -- half the weight of hummer - AND only one crate!
      blue_ctld_helis:AddCratesCargo("MRAP  : MG",              {"Blue MRAP MG"},          CTLD_CARGO.Enum.VEHICLE,    2,    6500,    nil,    'Motorized', nil,  'Base-HQ', nil, 'Light Vehicles') -- ~13,000 total realistic weight of MRAP (Caiman/Cougar)
      blue_ctld_helis:AddCratesCargo("Humvee: MG",              {"Blue Humvee MG"},        CTLD_CARGO.Enum.VEHICLE,    2,    2750,    nil,    'Motorized', nil,  'Base-HQ', nil, 'Light Vehicles') -- Humve realistic weights (M1114) === ~5500 kg
      blue_ctld_helis:AddCratesCargo("Humvee: AT",              {"Blue Humvee AT"},        CTLD_CARGO.Enum.VEHICLE,    2,    2900,    nil,    'Motorized', nil,  'Base-HQ', nil, 'Light Vehicles') -- AT, a bit heavier
      blue_ctld_helis:AddCratesCargo("APC: Fuchs MG",           {"Blue APC 1"},            CTLD_CARGO.Enum.VEHICLE,    3,    6300,   nil,    'Motorized', nil,  'Base-HQ', nil, 'Light Vehicles') -- ~19,000kg realistic weight of German Fuchs
            -- Anti-Aircraft:
      blue_ctld_helis:AddCratesCargo("AA Avenger",              {"Blue Humvee AA"},        CTLD_CARGO.Enum.VEHICLE,    3,    1500,    nil,    'Anti-Air',  nil,  'Base-HQ', nil, 'Anti-Air') -- AA: gunna make em work for it ;)
            -- Support Units:
      blue_ctld_helis:AddCratesCargo("Truck: Cargo",            {"Blue Cargo Truck"},      CTLD_CARGO.Enum.VEHICLE,    2,    4500,    nil,    'Logistics',   nil,  'Base-HQ', nil, 'Logistics') -- Cargo Truck + CP for Re-Arming

    -- Asset Customization: ARMOUR DEPOT VEHICLES ******************************************************************************************************************************

        -- These can ONLY be built at the WAR FACTORY:        In zone 'Blue Armour Depot'
            -- Light Armour and Mechanized:
      blue_ctld_helis:AddCratesCargo("APC: Stryker MG",         {"Blue Stryker MG"},        CTLD_CARGO.Enum.VEHICLE,    3,    5500,   nil,    'Light Armour', nil,  'Blue Armour Depot', nil, 'Blue Armour Depot') -- ~16.5t combat weight
      blue_ctld_helis:AddCratesCargo("APC: Stryker AT",         {"Blue Stryker AT"},        CTLD_CARGO.Enum.VEHICLE,    3,    5800,   nil,    'Light Armour', nil,  'Blue Armour Depot', nil, 'Blue Armour Depot') -- 
      blue_ctld_helis:AddCratesCargo("APC: Amphibious",           {"Blue AAV-7"},           CTLD_CARGO.Enum.VEHICLE,    4,    7200,   nil,    'Light Armour', nil,  'Blue Armour Depot', nil, 'Blue Armour Depot') -- ~29t realistic weight
      blue_ctld_helis:AddCratesCargo("IFV: LAV-25",               {"Blue LAV-25"},          CTLD_CARGO.Enum.VEHICLE,    3,    4500,   nil,    'Light Armour', nil,  'Blue Armour Depot', nil, 'Blue Armour Depot') -- ~13t realistically
      blue_ctld_helis:AddCratesCargo("IFV: Bradley",              {"Blue Bradley"},         CTLD_CARGO.Enum.VEHICLE,    4,    7000,   nil,    'Light Armour', nil,  'Blue Armour Depot', nil, 'Blue Armour Depot') -- ~28t realistic weight
            -- Anti-Aircraft:
      blue_ctld_helis:AddCratesCargo("AA Chaperal ",             {"Blue Chaperal"},         CTLD_CARGO.Enum.VEHICLE,    4,    3300,   nil,    'Anti-Air',     nil,  'Blue Armour Depot', nil, 'Anti-Air') -- AA: gunna make em work for it ;)
            -- Support Units:
      blue_ctld_helis:AddCratesCargo("Truck: Fuel ",             {"Blue Fuel Truck"},        CTLD_CARGO.Enum.VEHICLE,    2,    4500,    nil,    'Logistics',    nil, 'Base-HQ', nil, 'Logistics') -- Outfitters: Refueller Truck + CP for Fuel-Up

    -- Asset Customization: WAR FACTORY VEHICLES ********************************************************************************************************************************

        -- These can ONLY be built at the WAR FACTORY 2:      In zone 'Blue War Factory II'
        -- Heavy Armour and AA Systems
            -- Tanks
                -- Tech 1 Tanks
      blue_ctld_helis:AddCratesCargo("  I: Abrams M1A2",        {"Blue Abrams"},          CTLD_CARGO.Enum.VEHICLE,    5,    12000,   nil, 'Hard Armour', nil, 'Blue War Factory', nil, 'Blue War Factory') -- ~60t M1A2 MBT
      blue_ctld_helis:AddCratesCargo("  I: Leopard 2",          {"Blue Leopard 2"},       CTLD_CARGO.Enum.VEHICLE,    5,    12000,   nil, 'Hard Armour', nil, 'Blue War Factory', nil, 'Blue War Factory') -- ~60t Leo 2 MBT
            -- Battlefield Support:
      blue_ctld_helis:AddCratesCargo("  I: MGS Destroyer",      {"Blue MGS"},             CTLD_CARGO.Enum.VEHICLE,    3,    6300,   nil, 'Hard Armour', nil, 'Blue War Factory', nil, 'Blue War Factory')  -- Stryker MGS
            -- Anti-Aircraft:
      blue_ctld_helis:AddCratesCargo("AA Linebacker",           {"Blue Linebacker"},      CTLD_CARGO.Enum.VEHICLE,    4,    7000,   nil, 'Anti-Air',    nil, 'Blue War Factory', nil, 'Blue War Factory')  -- Bradley based AA
            -- Suport Units:
      blue_ctld_helis:AddCratesCargo("Truck: Repair",           {"Blue Repair Truck"},    CTLD_CARGO.Enum.VEHICLE,    2,    4500,    nil, 'Logistics',   nil, 'Base-HQ', nil, 'Logistics')                 -- Repair Truck
                -- ...Tech 2 Tanks
      blue_ctld_helis:AddCratesCargo(" II: Challenger2",        {"Blue Challenger 2"},    CTLD_CARGO.Enum.VEHICLE,    6,    11000,   nil, 'Hard Armour', nil, 'Blue War Factory', nil, 'Blue War Factory') -- ~66t Chally 2
      blue_ctld_helis:AddCratesCargo(" II: Leopard 2.3",        {"Blue Leopard 2.3"},     CTLD_CARGO.Enum.VEHICLE,    5,    12500,   nil, 'Hard Armour', nil, 'Blue War Factory', nil, 'Blue War Factory')
                -- ...Tech 3 Tanks
      blue_ctld_helis:AddCratesCargo("III: Merkava IV",         {"Blue Merkava"},         CTLD_CARGO.Enum.VEHICLE,    6,    11000,   nil, 'Hard Armour', nil, 'Blue War Factory', nil, 'Blue War Factory') -- ~65t Merkava
      blue_ctld_helis:AddCratesCargo("III: Abrams M1A2C",       {"Blue Abrams 2"},        CTLD_CARGO.Enum.VEHICLE,    6,    11000,   nil, 'Hard Armour', nil, 'Blue War Factory', nil, 'Blue War Factory')

    -- Asset Customization: SUPPORT FOUNDRY **************************************************************************************************************************************

        -- These can ONLY be built at the SUPPORT FOUNDRY:    In zone 'Blue Support Foundry'
        -- Heavy Mortars, Battery, Intel Posts, ...JOINT Command, Logistics, Repair and Refueling Trucks as sets... FARP Deployment and more.
              -- Heavy Mortars
      blue_ctld_helis:AddTroopsCargo("Mortar Base",                {"Blue MOR3"},          CTLD_CARGO.Enum.TROOPS,     16,    150,  nil,    'Artillery', nil,   'Blue Barracks') --- 8 mortars, 8 men!
              -- Rockets & Battery
      blue_ctld_helis:AddCratesCargo("Rockets: Technical",   {"Blue Technical Rockets"},  CTLD_CARGO.Enum.VEHICLE,     2,    1200,  nil,    'Artillery', nil,   'Blue Support Foundry', nil, 'Support Foundry')
      blue_ctld_helis:AddCratesCargo("Rockets: MLRS",        {"Blue MLRS-FDDM"},          CTLD_CARGO.Enum.VEHICLE,     4,    6300,  nil,    'Artillery', nil,   'Blue Support Foundry', nil, 'Support Foundry') -- ~25t MLRS
              -- Big Guns
      blue_ctld_helis:AddCratesCargo("Gun: Howitzer",             {"Blue Howitzer"},      CTLD_CARGO.Enum.VEHICLE,     2,    3500,  nil,    'Artillery', nil,   'Blue Support Foundry', nil, 'Support Foundry') -- M777 type
      blue_ctld_helis:AddCratesCargo("Gun: Paladin",              {"Blue Paladin"},       CTLD_CARGO.Enum.VEHICLE,     4,    7000,  nil,    'Artillery', nil,   'Blue Support Foundry', nil, 'Support Foundry') -- ~28t M109
              -- SAM / AAA Systems
      blue_ctld_helis:AddCratesCargo("C-RAM Site",            {"Blue C-RAM Plus"},         CTLD_CARGO.Enum.VEHICLE,    4,    8000,  nil,    'Anti-Air', nil,   'Blue Support Foundry', nil, 'Support Foundry')
      blue_ctld_helis:AddCratesCargo("Hawk Site",             { "Blue Hawk System 1"},     CTLD_CARGO.Enum.VEHICLE,    4,    5000,  nil,    'Anti-Air', nil,   'Blue Support Foundry', nil, 'Support Foundry')
      blue_ctld_helis:AddCratesCargo("Patriot Site",          { "Blue Patriot System 1"},  CTLD_CARGO.Enum.VEHICLE,    6,    8000,  nil,    'Anti-Air', nil,   'Blue Support Foundry', nil, 'Support Foundry')

    -- Asset Customization: COMBINED VEHICLES ************************************************************************************************************************************

        -- These can ONLY be built at the COMBINED FACTORY:   In zone 'Blue Combined Factory'
        -- Combined Vehicle/Infantry Groups (and Statics??!)  Basically for (furnished!) Bunker and SAMsite Deployment...
                                                  -- These are freely yours:
      blue_ctld_helis:AddCratesCargo("Guard Group",     {"Blue Guard Point" },      CTLD_CARGO.Enum.VEHICLE,    3,  1200,  nil, 'Guard Posts', nil, 'Base-HQ', nil, 'Barracks')  
            -- Tower:                    - Only Available if you have 'Blue Barracks'
      blue_ctld_helis:AddCratesCargo("Guard Tower",     { "Blue Guard Point 2" },   CTLD_CARGO.Enum.VEHICLE,    3,  1500,  nil, 'Guard Posts', nil, 'Base-HQ', nil, 'Barracks')                          
            -- Bunker:                    - Only Available if you have 'Blue Armour Depot'
      blue_ctld_helis:AddCratesCargo("Guard Bunker",    { "Blue Guard Point 3" },   CTLD_CARGO.Enum.VEHICLE,    4,  2000,  nil, 'Guard Posts', nil, 'Base-HQ', nil, 'Barracks')                          
            -- Outpost:                   - Only Available if you have 'Blue War Factory'
      blue_ctld_helis:AddCratesCargo("Guard Outpost",   { "Blue Guard Point 4" },   CTLD_CARGO.Enum.VEHICLE,    5,  2500,  nil, 'Guard Posts', nil, 'Base-HQ', nil, 'Barracks')                          
            -- AAA Defense Post:           - Only Available if you have 'Airbase'
      blue_ctld_helis:AddCratesCargo("AAA Defenders",   { "Blue AAA Defenders",},   CTLD_CARGO.Enum.VEHICLE,    6,  1200,  nil, 'Anti-Air',    nil, 'Base-HQ', nil, 'Support Foundry')
            -- SAM Defense Post             -- Only Available if you have 'Airbase'
      blue_ctld_helis:AddCratesCargo("SAM Defenders",   { "Blue SAM Defenders", },  CTLD_CARGO.Enum.VEHICLE,    6,  1200,  nil, 'Anti-Air',    nil, 'Base-HQ', nil, 'Support Foundry')

-- ********************************************************************************************************************************************************************************
-- Asset Customization: INTELLIGENCE:
-- ********************************************************************************************************************************************************************************

    -- Asset Customization: INTEL VEHICLES ************************************************************************************************************************************
        -- These can ONLY be built at the INTELLIGENCE SITE:   In zone 'Blue Intel Site'
            -- Agents and Spies have the ability to reveal enemy locations within a mile, or sneak into enemy camps to steal data!
      blue_ctld_helis:AddCratesCargo("Spy Car",   { "Blue Intel Spy Car"} ,   CTLD_CARGO.Enum.VEHICLE,    1,  1200,  nil, 'Intelligence', nil, 'Intelligence', nil, 'Base-HQ') --
      blue_ctld_helis:AddCratesCargo("Agent Car", { "Blue Intel Agent Car" }, CTLD_CARGO.Enum.VEHICLE,    1,  1200,  nil, 'Intelligence', nil, 'Intelligence', nil, 'Base-HQ') --                         
            -- Intel Nodes are ground-based listeners
      blue_ctld_helis:AddCratesCargo("Drone Node",{ "Blue Intel Node" },      CTLD_CARGO.Enum.VEHICLE,    1,  1000,  nil, 'Intelligence', nil, 'Intelligence', nil, 'Base-HQ') --                         
            -- Intel Cars see what's around them, but to a solid 2nm radius as they deploy small drones, only when stopped for 2+ minutes.
      blue_ctld_helis:AddCratesCargo("Drone Car", { "Blue Intel Car" },       CTLD_CARGO.Enum.VEHICLE,    2,  1500,  nil, 'Intelligence', nil, 'Intelligence', nil, 'Base-HQ') --                         
            -- Intel Huts simply see what's around them, but to a whopping 3nm radius as they deploy small drones.
      blue_ctld_helis:AddCratesCargo("Drone Hut", { "Blue Intel Hut" },       CTLD_CARGO.Enum.VEHICLE,    2,  2000,  nil, 'Intelligence', nil, 'Intelligence', nil, 'Base-HQ') --                         
            -- Intel Radar are significant radar stations that will provide radar out to 5nm radius
      blue_ctld_helis:AddCratesCargo("Radar",     { "Blue Intel Radar" },     CTLD_CARGO.Enum.VEHICLE,    3,  3000,  nil, 'Intelligence', nil, 'Intelligence', nil, 'Base-HQ') --                         
            -- Intel Jammers block enemy radar, comms, some weapons and navigation relays over a 3-5nm radius, undulating
      blue_ctld_helis:AddCratesCargo("Jammer",    { "Blue Intel Jammer" },    CTLD_CARGO.Enum.VEHICLE,    3,  3000,  nil, 'Intelligence', nil, 'Intelligence', nil, 'Base-HQ') --                         

-- ********************************************************************************************************************************************************************************
-- Asset Customization: RESUPPLY:
-- ********************************************************************************************************************************************************************************
        -- Resupply Convoys:                              -- If you have LOGISTICS                      (Acts as Mobile Logistics, Can Field Resupply)
      blue_ctld_helis:AddCratesCargo("Resupply Convoy",    {"Blue Supply Convoy"}, CTLD_CARGO.Enum.VEHICLE,    3,    4500,    nil,    'Logistics', nil, 'Blue Support Foundry', nil, 'Base-HQ')
      blue_ctld_helis:AddCratesCargo("Resupply Armed",     {"Blue Armed Convoy"},  CTLD_CARGO.Enum.VEHICLE,    6,    4500,    nil,    'Logistics', nil, 'Blue Support Foundry', nil, 'Base-HQ')
      blue_ctld_helis:AddCratesCargo("Resupply Heavy",     {"Blue Hard Convoy"},   CTLD_CARGO.Enum.VEHICLE,    9,    4500,    nil,    'Logistics', nil, 'Blue Support Foundry', nil, 'Base-HQ')

-- ********************************************************************************************************************************************************************************
-- Asset Customization: FORWARD BASES:
-- ********************************************************************************************************************************************************************************

   -- add deployable base-like infrastructure...
   --   EXAMPLE:   
   --      blue_ctld_helis:AddCratesCargo("Forward Base",    {"Blue FOB"},      CTLD_CARGO.Enum.FOB,       2,            2775,             10,        'Base-HQ'  )
   --              Parameters:    'MenuName',        {'groupNames'},    CTLD_Type,                 cratesNum,    weightPerCrate,   Stock,     LocationLimitedByZone --> #toDo: does this work for bases?)

-- Forward Bases:
-- *******************************

-- Asset Customization: LOGISTIC BASES ******************************************************************************************************************************************
    -- Truck Stops for Deployment of Resources.  
        -- Will carry supplies (at cost) to any facility in any ADJOINING sector. 
    -- FOB (Standard)
        -- FOB Camp for resembling the Cargo and Troop Loading as Base-HQ ->  Advancing at least the simplest of units to the front! 
        -- add infantry unit called "Forward Ops Base" using template "FOB", of type FOB, size 4, i.e. needs four crates to be build:  <- why does that say infantry? xDiff
      blue_ctld_helis:AddCratesCargo("FOB",                     {"Blue FOB"},       CTLD_CARGO.Enum.FOB,    3,    5000,     nil,    'Forward Bases', nil, 'Base-HQ', nil, 'Base-HQ')
    -- FARP (Base)
      blue_ctld_helis:AddCratesCargo("FOB FARP",                {"Blue FARP Lite"}, CTLD_CARGO.Enum.FOB,    5,    5000,     nil,    'Forward Bases', nil, 'Base-HQ', nil, 'Base-HQ')
    -- Black Site (Intel Assets)
      blue_ctld_helis:AddCratesCargo("Black Site",              {"Blue Outpost 1"}, CTLD_CARGO.Enum.FOB,    2,    5000,     nil,    'Forward Bases', nil, 'Base-HQ', nil, 'Base-HQ')
    -- FARP (Lite)
    --  blue_ctld_helis:AddCratesCargo("FARP",                  {"Blue FARP"},      CTLD_CARGO.Enum.FOB,    3,    5000,     nil,    'Forward Bases', nil, 'Base-HQ', nil, 'Base-HQ') - doeesn't work, however can use FOB Base

-- Asset Customization: SPY BASES ******************************************************************************************************************************************
    -- Intel Camp Trucks for Deployment of Persistant Drones and sporadic radar, in modest area of effect. 

-- ********************************************************************************************************************************************************************************
-- Asset Customization: REPAIR GROUPS:
-- ********************************************************************************************************************************************************************************

   -- add crates to repair FOB or VEHICLE type units - the 2nd parameter needs to match the template you want to repair,
   -- e.g. the "Humvee" here refers back to the "Humvee" crates cargo added above (same template!)
--   blue_ctld_helis:AddCratesRepair("Repair Rover - LUV",      "Blue Repair Truck",                    CTLD_CARGO.Enum.REPAIR,1, 700, nil,        nil, 'Base-HQ')
--[[
env.info("[CARGO] Crates Now Listed: ")
-- 3. Access listings BEFORE starting
for _, cargo in pairs(blue_ctld_helis.CrateCargos) do
    env.info("CTLD Preview: " .. cargo.desc .. " requires " .. cargo.cratesRequired .. " crates.")
end
env.info("[CARGO] Crates Finished Listing ")

    -- ideally we'll itterate through already available units (from certain categories?) to then add repair crates for...  
    -- For Each Light Armour
          local lightArmourItems    = blue_ctld_helis:GetCratesCargoListByCategory('Light Armour')
          for _, lightArmour in pairs(lightArmourItems) do
              blue_ctld_helis:AddCratesRepair("Repair Kit for "..lightArmour.MenuName, lightArmour.Templates[1], CTLD_CARGO.Enum.REPAIR,  1, 500, nil, 'Supplies', nil, 'Base-HQ', nil, 'Forward Bases', nil, nil)
          end
    -- For each ARMOUR
          local hardArmourItems     = blue_ctld_helis:GetCratesCargoListByCategory('Armour')
          for _, hardArmour in pairs(hardArmourItems) do
              blue_ctld_helis:AddCratesRepair("Repair Kit for "..hardArmour.MenuName, hardArmour.Templates[1], CTLD_CARGO.Enum.REPAIR,  1, 500, nil, 'Supplies', nil, 'Base-HQ', nil, 'Forward Bases', nil, nil)
          end
    -- For each Artillery
          local ArtyItems           = blue_ctld_helis:GetCratesCargoListByCategory('Artillery')
          for _, Arty in pairs(ArtyItems) do
              blue_ctld_helis:AddCratesRepair("Repair Kit for "..Arty.MenuName, Arty.Templates[1], CTLD_CARGO.Enum.REPAIR,  1, 500, nil, 'Supplies', nil, 'Base-HQ', nil, 'Forward Bases', nil, nil)
            -- EXAMPLE :  CTLD:AddCratesRepair(Name,                             Template,         Type,                 NoCrates, PerCrateMass, Stock, SubCategory, DontShowInMenu, Location, UnitTypes, Category, TypeName, ShapeName)
          end
    -- For each Base Type
          local BaseItems           = blue_ctld_helis:GetCratesCargoListByCategory('Forward Bases')
          for _, Base in pairs(BaseItems) do
              blue_ctld_helis:AddCratesRepair("Repair Kit for "..Base.MenuName, Base.Templates[1], CTLD_CARGO.Enum.REPAIR,  1, 500, nil, 'Supplies', nil, 'Base-HQ', nil, 'Forward Bases', nil, nil)
          end
]]
   blue_ctld_helis:AddCratesRepair("Repair Kit - Armour",                "Blue Repair Crate MBT",       CTLD_CARGO.Enum.REPAIR,1, 1500,  nil, 'Supplies', nil, 'Base-HQ', nil, 'Forward Bases', nil, nil)
   blue_ctld_helis:AddCratesRepair("Repair Kit - FOB",                   "Blue Repair Crate FOB",       CTLD_CARGO.Enum.REPAIR,1, 2500,  nil, 'Supplies', nil, 'Base-HQ', nil, 'Forward Bases', nil, nil)
   blue_ctld_helis:AddCratesRepair("Repair Kit - FARP",                  "Blue Repair Crate FARP",      CTLD_CARGO.Enum.REPAIR,1, 2500,  nil, 'Supplies', nil, 'Base-HQ', nil, 'Forward Bases', nil, nil)
   blue_ctld_helis:AddCratesRepair("Repair Kit - Complete",              "Blue Repair Crate FARP Base", CTLD_CARGO.Enum.REPAIR,1, 4000,  nil, 'Supplies', nil, 'Base-HQ', nil, 'Forward Bases', nil, nil)
   blue_ctld_helis.repairtime = 300 -- takes 300 seconds to repair something

-- ********************************************************************************************************************************************************************************
-- Asset Customization: STATIC ITEMS:
-- ********************************************************************************************************************************************************************************

   -- add static cargo objects, e.g ammo chests - the name needs to refer to a STATIC object in the mission editor, 
   -- here: it\'s the UNIT name (not the GROUP name!), the second parameter is the weight in kg.
        blue_ctld_helis:AddStaticsCargo("Blue Ammo",800, 'Supplies', nil, 'Base-HQ', nil, 'Base-HQ')
        blue_ctld_helis:AddStaticsCargo("Blue Fuel",1000, 'Supplies', nil, 'Base-HQ', nil, 'Base-HQ')
        blue_ctld_helis:AddStaticsCargo("Blue Gear",600, 'Supplies', nil, 'Base-HQ', nil, 'Base-HQ')
--[[  
        xxx - DO NOT - USE THESE FOR CTLD xxx
              * Ammo box (type "ammo_crate")
              * M117 bomb crate (type name "m117_cargo")
              * Dual shell fuel barrels (type name "barrels")
              * UH-1H net (type name "uh1h_cargo")
]]
-- ********************************************************************************************************************************************************************************
--    ZONES:
-- ********************************************************************************************************************************************************************************
    -- CTLD Zones:  Load Zone, Drop Zone, Move Zone(s), and SHIP NAMES can be used as CTLD Loading Zones!

    -- Add a zone of type LOAD to our setup. Players can load any troops and crates here as defined in 1.2 above.
    -- "Loadzone" is the name of the zone from the ME. Players can load, if they are inside the zone.
    -- Smoke and Flare color for this zone is blue, it is active (can be used) and has a radio beacon.
        blue_ctld_helis:AddCTLDZone("Base-HQ",CTLD.CargoZoneType.LOAD,SMOKECOLOR.Blue,true,true)

    -- Add a zone of type DROP. Players can drop crates here.
    -- Smoke and Flare color for this zone is blue, it is active (can be used) and has a radio beacon.
    -- NOTE: Troops can be unloaded anywhere, also when hovering in parameters.
        -- blue_ctld_helis:AddCTLDZone("Dropzone",CTLD.CargoZoneType.DROP,SMOKECOLOR.Green,true,true)

    -- Add two zones of type MOVE. Dropped troops and vehicles will move to the nearest one. See options.
    -- Smoke and Flare color for this zone is blue, it is active (can be used) and has a radio beacon.
        -- blue_ctld_helis:AddCTLDZone("Movezone",CTLD.CargoZoneType.MOVE,SMOKECOLOR.Orange,false,false)
        -- blue_ctld_helis:AddCTLDZone("Movezone2",CTLD.CargoZoneType.MOVE,SMOKECOLOR.White,true,true)

   -- Add a zone of type SHIP to our setup. Players can load troops and crates from this ship
   -- "Tarawa" is the unitname (callsign) of the ship from the ME. Players can load, if they are inside the zone.
   -- The ship is 240 meters long and 20 meters wide.
   -- Note that you need to adjust the max hover height to deck height plus 5 meters or so for loading to work.
   -- When the ship is moving, avoid forcing hoverload.
      -- #toDo:  Get Ships Working!
          -- blue_ctld_helis:AddCTLDZone("Tarawa",        CTLD.CargoZoneType.SHIP,    SMOKECOLOR.Blue,true,true,240,20)
          -- blue_ctld_helis:AddCTLDZone("Enterprise",    CTLD.CargoZoneType.SHIP,    SMOKECOLOR.Blue,true,true,240,20)

   -- ********************************************************************************************************************************************************************************
        -- *** USER CONFIGURATION:  *** --
   -- ********************************************************************************************************************************************************************************
            -- Here's where much of the client decisions are made..
   blue_ctld_helis.debug                            = false
   blue_ctld_helis.useprefix                        = true              -- (DO NOT SWITCH THIS OFF UNLESS YOU KNOW WHAT YOU ARE DOING!) Adjust **before** starting CTLD. If set to false, *all* choppers of the coalition side will be enabled for CTLD.
   blue_ctld_helis.CrateDistance                    = 300               -- List and Load crates in this radius only.
   blue_ctld_helis.PackDistance                     = 50                -- Pack crates in this radius only
   blue_ctld_helis.dropcratesanywhere               = true              -- Option to allow crates to be dropped anywhere.
   blue_ctld_helis.dropAsCargoCrate                 = false             -- Hercules only: Parachuted herc cargo is not unpacked automatically but placed as crate to be unpacked. Needs a cargo with the same name defined like the cargo that was dropped.
   blue_ctld_helis.maximumHoverHeight               = 18                -- Hover max this high to load in meters.
   blue_ctld_helis.minimumHoverHeight               = 4                 -- Hover min this low to load in meters.
   blue_ctld_helis.forcehoverload                   = false             -- Crates (not: troops) can **only** be loaded while hovering.
   blue_ctld_helis.hoverautoloading                 = false             -- Crates in CrateDistance in a LOAD zone will be loaded automatically if space allows.
   blue_ctld_helis.smokedistance                    = 2000              -- Smoke or flares can be request for zones this far away (in meters).
   blue_ctld_helis.movetroopstowpzone               = true              -- Troops and vehicles will move to the nearest MOVE zone...
   blue_ctld_helis.movetroopsdistance               = 5000              -- .. but only if this far away (in meters)
   blue_ctld_helis.smokedistance                    = 2000              -- Only smoke or flare zones if requesting player unit is this far away (in meters)
   blue_ctld_helis.suppressmessages                 = false             -- Set to true if you want to script your own messages.
   blue_ctld_helis.repairtime                       = 30                -- Number of seconds it takes to repair a unit.
   blue_ctld_helis.buildtime                        = 3                 -- Number of seconds it takes to build a unit. Set to zero or nil to build instantly.
   blue_ctld_helis.cratecountry                     = country.id.CJTF_BLUE -- Keep as Combined Forces - ID of crates. Will default to country.id.RUSSIA for RED coalition setups.
   blue_ctld_helis.allowcratepickupagain            = true              -- allow re-pickup crates that were dropped.
   blue_ctld_helis.enableslingload                  = true              -- allow cargos to be slingloaded - might not work for all cargo types
   blue_ctld_helis.pilotmustopendoors               = false             -- force opening of doors
   blue_ctld_helis.SmokeColor                       = SMOKECOLOR.Red    -- default color to use when dropping smoke from heli 
   blue_ctld_helis.FlareColor                       = FLARECOLOR.Red    -- color to use when flaring from heli
   blue_ctld_helis.basetype                         = "container_cargo" -- default shape of the cargo container
-- Remember: - DO NOT - USE THESE FOR CTLD:  Ammo box (type "ammo_crate"), M117 bomb crate (type name "m117_cargo"), Dual shell fuel barrels (type name "barrels"), UH-1H net (type name "uh1h_cargo")
   blue_ctld_helis.droppedbeacontimeout             = 1200              -- dropped beacon lasts 20 minutes  (*changed from default 10)
   blue_ctld_helis.usesubcats                       = true              -- use sub-category names for crates, adds an extra menu layer in "Get Crates", useful if you have > 10 crate types.
   blue_ctld_helis.placeCratesAhead                 = false             -- place crates straight ahead of the helicopter, in a random way. If true, crates are more neatly sorted.
   blue_ctld_helis.nobuildinloadzones               = false             -- forbid players to build stuff in LOAD zones if set to `true`
   blue_ctld_helis.movecratesbeforebuild            = false             -- crates must be moved once before they can be build. Set to false for direct builds.
   blue_ctld_helis.surfacetypes                     = {land.SurfaceType.LAND,land.SurfaceType.ROAD,land.SurfaceType.RUNWAY,land.SurfaceType.SHALLOW_WATER} -- surfaces for loading back objects.
   blue_ctld_helis.nobuildmenu                      = false             -- if set to true effectively enforces to have engineers build/repair stuff for you.
   blue_ctld_helis.RadioSound                       = "beacon.ogg"      -- -- this sound will be hearable if you tune in the beacon frequency. Add the sound file to your miz.
   blue_ctld_helis.RadioSoundFC3                    = "beacon.ogg"      -- this sound will be hearable by FC3 users (actually all UHF radios); change to something like "beaconsilent.ogg" and add the sound file to your miz if you don't want to annoy FC3 pilots.
   blue_ctld_helis.enableChinookGCLoading           = true              -- this will effectively suppress the crate load and drop for CTLD_CARGO.Enum.STATIC types for CTLD for the Chinook
   blue_ctld_helis.TroopUnloadDistGround            = 3.5               -- If hovering, spawn dropped troops this far away in meters from the helo  (changed from 5)
   blue_ctld_helis.TroopUnloadDistHover             = 1.5               -- If grounded, spawn dropped troops this far away in meters from the helo
   blue_ctld_helis.TroopUnloadDistGroundHook        = 6                 -- On the ground, unload troops this far behind the Chinook
   blue_ctld_helis.TroopUnloadDistHoverHook         = 3.5               -- When hovering, unload troops this far behind the Chinook
   blue_ctld_helis.ChinookTroopCircleRadius         = 5                 -- Radius for troops dropping in a nice circle. Adjust to your planned squad size for the Chinook. -- this was an odd man out... found in 'recommended settings'
   blue_ctld_helis.showstockinmenuitems             = false             -- When set to true, the menu lines will also show the remaining items in stock (that is, if you set any), downside is that the menu for all will be build every 30 seconds anew.
   blue_ctld_helis.onestepmenu                      = false             -- When set to true, the menu will create Drop and build, Get and load, Pack and remove, Pack and load, Pack. it will be a 1 step solution.
   blue_ctld_helis.SoldierWeight                    = 130               -- REALISM: Standard modern combat load average (kg)
   -- Hercules settings (C-130J-30)
   blue_ctld_helis.dropAsCargoCrate = true -- Hercules only drops cargo as crate and needs to be unpacked (cargo drops!)
   blue_ctld_helis.UseC130LoadAndUnload = true -- use C130s inbuilt loading system
   blue_ctld_helis.C130basetype = "cds_crate" -- Standard parachute crate
   blue_ctld_helis.FixedMinAngels = 50 --min drop height in m - about 170ft
   blue_ctld_helis.FixedMaxAngels = 5000 -- max drop height in m - about 16500ft
   blue_ctld_helis.UnitDistance = 100 -- pickup zone for c130s inbuilt cargo system in m
   blue_ctld_helis.TroopUnloadDistGroundHerc = 25 -- On the ground, unload troops this far behind the Hercules
--------- DEFAULT (WORKING) SPECS FOR REF: ---------------------------
   -- ********************************************************************************************************************************************************************************
    -- Cargo Element Capabilities:
   -- ********************************************************************************************************************************************************************************
      -- E.g. update unit capabilities for testing. Please stay realistic in your mission design.
      -- Make a Gazelle load a heavy truck, this type can load both crates and troops and eight of each type, up to 4000 kgs:

   -- Default unit type capabilities are:
local ctld_airframe_capabilities                  = {}
      ctld_airframe_capabilities["SA342Mistral"]  = {type="SA342Mistral",   crates=false,   troops=true,  cratelimit = 0, trooplimit = 2,   length = 12,  cargoweightlimit = 350}
      ctld_airframe_capabilities["SA342L"]        = {type="SA342L",         crates=false,   troops=true,  cratelimit = 0, trooplimit = 1,   length = 12,  cargoweightlimit = 350}
      ctld_airframe_capabilities["SA342M"]        = {type="SA342M",         crates=false,   troops=true,  cratelimit = 0, trooplimit = 2,   length = 12,  cargoweightlimit = 350}
      ctld_airframe_capabilities["SA342Minigun"]  = {type="SA342Minigun",   crates=false,   troops=true,  cratelimit = 0, trooplimit = 1,   length = 12,  cargoweightlimit = 300}
      ctld_airframe_capabilities["UH-1H"]         = {type="UH-1H",          crates=true,    troops=true,  cratelimit = 1, trooplimit = 11,  length = 15,  cargoweightlimit = 1400}
      ctld_airframe_capabilities["Mi-8MT"]        = {type="Mi-8MT",         crates=true,    troops=true,  cratelimit = 2, trooplimit = 24,  length = 30,  cargoweightlimit = 4000}
      ctld_airframe_capabilities["Mi-8MTV2"]      = {type="Mi-8MTV2",       crates=true,    troops=true,  cratelimit = 2, trooplimit = 24,  length = 30,  cargoweightlimit = 4000}
      ctld_airframe_capabilities["Ka-50"]         = {type="Ka-50",          crates=false,   troops=false, cratelimit = 0, trooplimit = 0,   length = 15,  cargoweightlimit = 0} -- Single seat, no troop/cargo capacity
      ctld_airframe_capabilities["Mi-24P"]        = {type="Mi-24P",         crates=true,    troops=true,  cratelimit = 1, trooplimit = 8,   length = 18,  cargoweightlimit = 1500}
      ctld_airframe_capabilities["Mi-24V"]        = {type="Mi-24V",         crates=true,    troops=true,  cratelimit = 1, trooplimit = 8,   length = 18,  cargoweightlimit = 1500}
      ctld_airframe_capabilities["UH-60L"]        = {type="UH-60L",         crates=true,    troops=true,  cratelimit = 2, trooplimit = 11,  length = 18,  cargoweightlimit = 2800}
      ctld_airframe_capabilities["AH-64D_BLK_II"] = {type="AH-64D_BLK_II",  crates=false,   troops=true,  cratelimit = 0, trooplimit = 2,   length = 17,  cargoweightlimit = 250} 
      ctld_airframe_capabilities["MH-60R"]        = {type="MH-60R",         crates=true,    troops=true,  cratelimit = 1, trooplimit = 8,   length = 16,  cargoweightlimit = 1800} 
      ctld_airframe_capabilities["SH-60B"]        = {type="SH-60B",         crates=true,    troops=true,  cratelimit = 1, trooplimit = 8,   length = 16,  cargoweightlimit = 1800} 
      ctld_airframe_capabilities["Bronco-OV-10A"] = {type="Bronco-OV-10A",  crates= false,  troops=true,  cratelimit = 0, trooplimit = 5,   length = 13,  cargoweightlimit = 1000}
      ctld_airframe_capabilities["OH-6A"]         = {type="OH-6A",          crates=false,   troops=true,  cratelimit = 0, trooplimit = 4,   length = 7,   cargoweightlimit = 450}
      ctld_airframe_capabilities["OH58D"]         = {type="OH58D",          crates=false,   troops=false, cratelimit = 0, trooplimit = 0,   length = 14,  cargoweightlimit = 250}
      ctld_airframe_capabilities["CH-47Fbl1"]     = {type="CH-47Fbl1",      crates=true,    troops=true,  cratelimit = 4, trooplimit = 33,  length = 20,  cargoweightlimit = 10000}
      ctld_airframe_capabilities["C-130J-30"]     = {type="C-130J-30",      crates=true,    troops=true,  cratelimit = 10,trooplimit = 92,  length = 35,  cargoweightlimit = 19000}
    -- Invoke them into CTLD:
    for c, capeset in pairs(ctld_airframe_capabilities) do
      blue_ctld_helis:SetUnitCapabilities(
     capeset['type'],
     capeset['crates'],
     capeset['troops'],
     capeset['cratelimit'],
     capeset['trooplimit'],
     capeset['length'],
     capeset['cargoweightlimit']
      )
blue_ctld_helis.enableFixedWing = true
    --  trigger.action.outText('Capabilities Set For: '..capeset['type'], 10)
    end

  -- 2.2.2 Activate and deactivate zones
   -- Activate a Zone:
      -- Activate zone called Name of type #CTLD.CargoZoneType ZoneType:
      --    blue_ctld_helis:ActivateZone('Base-HQ',       CTLD.CargoZoneType.LOAD)
      --[[
            blue_ctld_helis:ActivateZone('pickzone1',     CTLD.CargoZoneType.LOAD)
            blue_ctld_helis:ActivateZone('pickzone2',     CTLD.CargoZoneType.LOAD)
            blue_ctld_helis:ActivateZone('pickzone3',     CTLD.CargoZoneType.LOAD)
            blue_ctld_helis:ActivateZone('pickzone4',     CTLD.CargoZoneType.LOAD)
            blue_ctld_helis:ActivateZone('pickzone5',     CTLD.CargoZoneType.LOAD)
            blue_ctld_helis:ActivateZone('pickzone6',     CTLD.CargoZoneType.LOAD)
            blue_ctld_helis:ActivateZone('pickzone7',     CTLD.CargoZoneType.LOAD)
            blue_ctld_helis:ActivateZone('pickzone8',     CTLD.CargoZoneType.LOAD)
            blue_ctld_helis:ActivateZone('pickzone9',     CTLD.CargoZoneType.LOAD)
            blue_ctld_helis:ActivateZone('pickzone10',    CTLD.CargoZoneType.LOAD)
            blue_ctld_helis:ActivateZone('pickzone11',    CTLD.CargoZoneType.LOAD)
            blue_ctld_helis:ActivateZone('pickzone12',    CTLD.CargoZoneType.LOAD)
            blue_ctld_helis:ActivateZone('pickzone13',    CTLD.CargoZoneType.LOAD)
            blue_ctld_helis:ActivateZone('pickzone14',    CTLD.CargoZoneType.LOAD)
            blue_ctld_helis:ActivateZone('pickzone15',    CTLD.CargoZoneType.LOAD)
            blue_ctld_helis:ActivateZone('pickzone16',    CTLD.CargoZoneType.LOAD)
            blue_ctld_helis:ActivateZone('pickzone100',   CTLD.CargoZoneType.LOAD)
            blue_ctld_helis:ActivateZone('pickzonetest',  CTLD.CargoZoneType.LOAD)
      ]]  
      -- Deactivate a zone:
        -- Deactivate zone called Name of type #CTLD.CargoZoneType ZoneType:
        --    blue_ctld_helis:DeactivateZone(Name,CTLD.CargoZoneType.DROP)

   -- ********************************************************************************************************************************************************************************
    -- More Config to carry on figuring out:
   -- ********************************************************************************************************************************************************************************

-- ********************************************************************************************************************************************************************************
    -- 2.2.3 Limit and manage available resources
-- ********************************************************************************************************************************************************************************
      -- When adding generic cargo types, you can effectively limit how many units can be dropped/build by the players, e.g.

         -- if you want to limit your stock, add a number (here: 10) as parameter after weight. No parameter / nil means unlimited stock.
        --      blue_ctld_helis:AddCratesCargo("Humvee",{"Humvee"},CTLD_CARGO.Enum.VEHICLE,2,2775,10)
         -- You can manually add or remove the available stock like so:
            -- Crates
      --        blue_ctld_helis:AddStockCrates("Humvee", 2)
      --        blue_ctld_helis:RemoveStockCrates("Humvee", 2)
            -- Troops
      --        blue_ctld_helis:AddStockTroops("Anti-Air", 2)
       --       blue_ctld_helis:RemoveStockTroops("Anti-Air", 2)
  --   Notes: Troops dropped back into a LOAD zone will effectively be added to the stock. Crates lost in e.g. a heli crash are just that - lost.

-- ********************************************************************************************************************************************************************************
    -- 2.2.4 Create own SET_GROUP to manage CTLD Pilot groups
-- ********************************************************************************************************************************************************************************
        -- Parameter: Set The SET_GROUP object created by the mission designer/user to represent the CTLD pilot groups.
        -- Needs to be set before starting the CTLD instance.
--[[
          local ctld_group_prefixes = {
            "TEST",
            "SpyBall",
            "Sovietski",
            "Tsar",
            "Putin",
            "Spectre",
            "CSAR",
            "Huey",
            "Hook",
            "Cargo",
            "BigBird",
            --
            "Ahmed",
            "Pietrov",
            "Paul",
            "Jester",
            "Player",
            "Player1",
            --
            "helicargo",
            "MEDEVAC",
            "transport"
                }
          for p, prefix in pairs(ctld_group_prefixes) do
            local myset = SET_GROUP:New():FilterPrefixes(prefix):FilterCoalitions(chosen_coalition):FilterStart()
                blue_ctld_helis:SetOwnSetPilotGroups(myset)
              --  trigger.action.outText('SetOwnSetPilotGroup:'..prefix, 10)
          end
]]
-- ********************************************************************************************************************************************************************************
    -- 3.   Events
-- ********************************************************************************************************************************************************************************
        -- The class comes with a number of FSM-based events that missions designers can use to shape their mission. These are:

  -- 3.1 OnAfterTroopsPickedUp
-- ********************************************************************************************************************************************************
    -- This function is called when a player has loaded Troops:
--[[
   function blue_ctld_helis:OnAfterTroopsPickedUp(From, Event, To, Group, Unit, Cargo)
    -- ... your code here ...
   end
    -- 3.2 OnAfterCratesPickedUp
-- ********************************************************************************************************************************************************
    -- This function is called when a player has picked up crates:

   function blue_ctld_helis:OnAfterCratesPickedUp(From, Event, To, Group, Unit, Cargo)
    -- ... your code here ...
   end
    -- 3.3 OnAfterTroopsDeployed
-- ********************************************************************************************************************************************************
    -- This function is called when a player has deployed troops into the field:

   function blue_ctld_helis:OnAfterTroopsDeployed(From, Event, To, Group, Unit, Troops)
    -- ... your code here ...
              ------> GROUP:InitHeading(Heading)  (We want the reprojected units to be FACING THE SAME WAY AS THE HELICOPTER)  Let's ensure 125m max range in every direction?
   end
    -- 3.4 OnAfterTroopsExtracted
-- ********************************************************************************************************************************************************
    -- This function is called when a player has re-boarded already deployed troops from the field:

   function blue_ctld_helis:OnAfterTroopsExtracted(From, Event, To, Group, Unit, Troops, Troopname)
    -- ... your code here ...
   end
    -- 3.5 OnAfterCratesDropped
-- ********************************************************************************************************************************************************
    -- This function is called when a player has deployed crates:

   function blue_ctld_helis:OnAfterCratesDropped(From, Event, To, Group, Unit, Cargotable)
    -- ... your code here ...
   end
    -- 3.6 OnAfterHelicopterLost
-- ********************************************************************************************************************************************************
    -- This function is called when a player has deployed left a unit or crashed/died:

   function blue_ctld_helis:OnAfterHelicopterLost(From, Event, To, Unitname, Cargotable)
    -- ... your code here ...
   end  
    -- 3.6 OnAfterCratesBuild, OnAfterCratesRepaired
-- ********************************************************************************************************************************************************
    -- This function is called when a player has build a vehicle or FOB:

   function blue_ctld_helis:OnAfterCratesBuild(From, Event, To, Group, Unit, Vehicle)
    -- ... your code here ...
   end

   function blue_ctld_helis:OnAfterCratesRepaired(From, Event, To, Group, Unit, Vehicle)
    -- ... your code here ...
   end
]]                                                                                                             --> NOTICE:   POINTS SYSTEM ACTIVATED:
-- ********************************************************************************************************************************************************
    -- 3.7 A simple SCORING example:
-- ********************************************************************************************************************************************************
    -- To award player with points, using the SCORING Class (SCORING: my_Scoring, CTLD: blue_ctld_helis)

   my_scoring = SCORING:New("Combat Transport")

   function blue_ctld_helis:OnAfterCratesDropped(From, Event, To, Group, Unit, Cargotable)
       local points = 10
       if Unit then
         local PlayerName = Unit:GetPlayerName()
         my_scoring:_AddPlayerFromUnit( Unit )
         my_scoring:AddGoalScore(Unit, "CTLD", string.format("Pilot %s has been awarded %d points for transporting cargo crates!", PlayerName, points), points)
       end
   end

   function blue_ctld_helis:OnAfterCratesBuild(From, Event, To, Group, Unit, Vehicle)
     local points = 5
     if Unit then
     local PlayerName = Unit:GetPlayerName()
     my_scoring:_AddPlayerFromUnit( Unit )
     my_scoring:AddGoalScore(Unit, "CTLD", string.format("Pilot %s has been awarded %d points for the construction of Units!", PlayerName, points), points)
     end
    end

-- ********************************************************************************************************************************************************
    -- 4. F10 Menu structure
-- ********************************************************************************************************************************************************
    -- CTLD management menu is under the F10 top menu and called "CTLD"
--[[

       -- 4.1 Manage Crates
              -- Use this entry to get, load, list nearby, drop, build and repair crates. Also see options.
       -- 4.2 Manage Troops
              -- Use this entry to load, drop and extract troops. NOTE - with extract you can only load troops from the field that were deployed prior. 
              -- Currently limited CTLD_CARGO troops, which are build from one template. Also, this will heal/complete your units as they are respawned.
       -- 4.3 List boarded cargo
              -- Lists what you have loaded. Shows load capabilities for number of crates and number of seats for troops.
       -- 4.4 Smoke & Flare zones nearby or drop smoke, beacon or flare from Heli
              -- Does what it says.
       -- 4.5 List active zone beacons
              -- Lists active radio beacons for all zones, where zones are both active and have a beacon. @see CTLD:AddCTLDZone()
       -- 4.6 Show hover parameters
              -- Lists hover parameters and indicates if theseblue_ctld_helis are curently fulfilled. Also @see options on hover heights.
       -- 4.7 List Inventory
              -- Lists inventory of available units to drop or build.
]]
-- ********************************************************************************************************************************************************
    -- 5. Support for fixed wings
-- ********************************************************************************************************************************************************
              -- Has now been incorporated by the MOOSE CTLD Masters (now to test the C-130-J and The Bronco!) 

-- ********************************************************************************************************************************************************
    -- 6. Save and Load Back units - Persistance!
-- ********************************************************************************************************************************************************

-- You can save and later load back units dropped or build to make your mission persistent. For this to work, you need to de-sanitize io and lfs in your MissionScripting.lua, 
-- which is located in your DCS installtion folder under Scripts. There is a risk involved in doing that; if you do not know what that means, this is possibly not for you.
        -- Use the following options to manage your saves:
                blue_ctld_helis.enableLoadSave = true -- allow auto-saving and loading of files
                blue_ctld_helis.saveinterval = 600 -- save every 10 minutes
                blue_ctld_helis.filename = "missionsave.csv" -- example filename
                blue_ctld_helis.filepath = "C:\\Users\\Administer\\Saved Games\\DCS\\Missions\\MyMission_X13" -- example path
                blue_ctld_helis.eventoninject = true -- fire OnAfterCratesBuild and OnAfterTroopsDeployed events when loading (uses Inject functions)
                blue_ctld_helis.useprecisecoordloads = true -- Instead if slightly varyiing the group position, try to maintain it as is
        -- Then use an initial load at the beginning of your mission:
                blue_ctld_helis:__Load(10)
        -- Caveat: If you use units built by multiple templates, they will effectively double on loading. Dropped crates are not saved. Current stock is not saved.

-- ********************************************************************************************************************************************************
    -- 7. Complex Example - Build a complete FARP from a CTLD crate drop
-- ********************************************************************************************************************************************************

        -- Prerequisites - you need to add a cargo of type FOB Base to your CTLD instance, for simplification reasons we call it FOB:
                blue_ctld_helis:AddCratesCargo("FARP Base",{"FARP Base"},CTLD_CARGO.Enum.FOB,2)
        -- The following code will build a FARP at the coordinate the FOB was dropped and built (the UTILS function used below does not need a template for the statics):
            -- FARP Radio. First one has 130AM name London, next 131 name Dallas, and so forth. 
            local FARPFreq = 129
            local FARPName = 1  --numbers 1..10
            -- FARP Callsign(s):
            local FARPClearnames = {
              [1]="London",
              [2]="Dallas",
              [3]="Paris",
              [4]="Moscow",
              [5]="Berlin",
              [6]="Rome",
              [7]="Madrid",
              [8]="Warsaw",
              [9]="Dublin",
              [10]="Perth",
              }

            function BuildAFARP(Coordinate)
              local coord = Coordinate  --Core.Point#COORDINATE

              local FarpNameNumber = ((FARPName-1)%10)+1   -- make sure 11 becomes 1 etc
              local FName = FARPClearnames[FarpNameNumber] -- get clear namee

              FARPFreq = FARPFreq + 1
              FARPName = FARPName + 1

              FName = FName .. "FARP "..FName.." @ "..tostring(FARPFreq).."AM" -- make name unique

              -- Get a Zone for loading 
              local ZoneSpawn = ZONE_RADIUS:New("FARP "..FName,Coordinate:GetVec2(),150,false)

              -- Spawn a FARP with our little helper and fill it up with resources (10t fuel each type, 10 pieces of each known equipment)
              -- UTILS.SpawnFARPAndFunctionalStatics(FName,Coordinate,ENUMS.FARPType.INVISIBLE,blue_ctld_helis.coalition,country.id.USA,FarpNameNumber,FARPFreq,radio.modulation.AM,nil,nil,nil,10,10)
              UTILS.SpawnFARPAndFunctionalStatics(
                FName,                                  -- FARP Friendly Name
                Coordinate,                             -- Coords
                ENUMS.FARPType.INVISIBLE,               -- FARP Type
                blue_ctld_helis.coalition,              -- Coalition
                country.id.USA,                         -- Country of Origin
                FarpNameNumber,                         -- Randomized Num for FARP Name
                FARPFreq,                               -- Frequency
                radio.modulation.AM,                    -- Modulation
                nil,                                    -- ADF (What is ADF) Frequency?
                nil,                                    -- Spawn Radius
                nil,                                    -- Vehicle Templates
                10,                                     -- Liquids to Stock
                10                                      -- Equippment to Stock
              )
              -- add a loadzone to CTLD
              blue_ctld_helis:AddCTLDZone("FARP "..FName,CTLD.CargoZoneType.LOAD,SMOKECOLOR.Blue,true,true)
              local m  = MESSAGE:New(string.format("FARP %s in operation!",FName),15,"CTLD"):ToBlue()
            end

            function blue_ctld_helis:OnAfterCratesBuild(From,Event,To,Group,Unit,Vehicle)
              local name = Vehicle:GetName()
              if string.find(name,"FARP Base",1,true) then
                local Coord = Vehicle:GetCoordinate()
                Vehicle:Destroy(false)
                BuildAFARP(Coord)
              end
            end

-- ********************************************************************************************************************************************************
    -- 8. Transport crates and troops with CA (Combined Arms) trucks
-- ********************************************************************************************************************************************************

        -- You can optionally also allow to CTLD with CA trucks and other vehicles:

            -- Create a SET_CLIENT to capture CA vehicles steered by players
            local truckers = SET_CLIENT:New():HandleCASlots():FilterCoalitions("blue"):FilterPrefixes("Truck"):FilterStart()
            -- Allow CA transport
            blue_ctld_helis:AllowCATransport(true,truckers)
            -- Set truck capability by typename
            blue_ctld_helis:SetUnitCapabilities("M 818", true, true, 2, 12, 9, 4500)

--[[
    -- Alternatively set truck capability with a UNIT object
      local GazTruck = UNIT:FindByName("GazTruck-1-1")
            blue_ctld_helis:SetUnitCapabilities(GazTruck, true, true, 2, 12, 9, 4500)
]]

--- Start the CTLD Engine:
     blue_ctld_helis:__Start(5)


     -- blue_ctld_planes:__Start(5)