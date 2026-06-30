Config = {}

Config.Locale = 'de-DE' -- or 'us-EN'


Config.NPC = {
    model = 's_m_o_busker_01',   -- bus driver npc
    coords = vec4(436.3567, -644.3607, 28.7403, 85.6714), -- exactly your starting point + heading
    scenario = 'WORLD_HUMAN_CLIPBOARD', -- animation
    BlipName = 'Bus Depot', -- blip Name
    BlipID = 513, -- blip ID
    BlipColor = 0, -- blip color
    BlipScale = 0.8, -- blip size
}

Config.StartPoint = vec3(436.3567, -644.3607, 28.7403)

Config.BusSpawn = {
    coords = vec4(424.9667, -640.6938, 28.5002, 176.2511),
    model = 'bus'
}

Config.DepotReturn = vec3(423.2031, -627.0826, 28.5002)

Config.RewardPerStop = 20

Config.DeleteMarker = {
    coords = vec3(423.2031, -627.0826, 28.5000),
    size = vec3(3, 3, 3)
}

Config.Routes = { -- Add as many routes as you like. :)
    {
        name = "Innenstadt Route",
        stops = {
            vec3(307.1847, -766.6255, 29.2418),
            vec3(114.0938, -785.0760, 31.3601),
            vec3(-206.8804, -667.5038, 33.6279),
            vec3(-121.2085, -305.5009, 39.7796),
            vec3(148.9651, -334.7967, 44.4332),
            vec3(270.8399, -528.0311, 43.2153),
            vec3(143.1851, -864.2984, 30.6254),
            vec3(179.7623, -1036.9707, 29.2723),
            vec3(357.2708, -1064.4745, 29.3876),
            vec3(410.0974, -800.8070, 29.2191),
            vec3(466.0590, -608.9686, 28.4994)
        }
    }
}