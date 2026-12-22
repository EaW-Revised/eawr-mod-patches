-- EAWR patch: tech levels in the multiplayer campaigns (see mp_tech.py).
-- A seat's research raises only that seat. When a seat reaches level N, every faction that is not human and is below N is
-- raised to N by a story event (EAWR_Tech_Push_MP.xml has the SET_TECH_LEVEL rewards). Nobody is lowered, and human
-- seats are never touched.
require("PGStoryMode")

EAWR_TECH_FACTIONS = { "Rebel", "Empire", "Underworld", "CIS", "Republic", "Sith", "Mandalorians", "Hapan", "Cartels",
                       "CSA", "Warlords" }

function Definitions()
    StoryModeEvents =
    {
        EAWR_Own_Tech_2 = Eawr_Tech_Reached_2,
        EAWR_Own_Tech_3 = Eawr_Tech_Reached_3,
        EAWR_Own_Tech_4 = Eawr_Tech_Reached_4,
        EAWR_Own_Tech_5 = Eawr_Tech_Reached_5
    }
end

function Eawr_Tech_Reached_2(message) if message == OnEnter then Eawr_Raise_Followers(2) end end
function Eawr_Tech_Reached_3(message) if message == OnEnter then Eawr_Raise_Followers(3) end end
function Eawr_Tech_Reached_4(message) if message == OnEnter then Eawr_Raise_Followers(4) end end
function Eawr_Tech_Reached_5(message) if message == OnEnter then Eawr_Raise_Followers(5) end end

function Eawr_Raise_Followers(level)
    local top = level
    local players = {}
    for i, name in ipairs(EAWR_TECH_FACTIONS) do
        local p = Find_Player(name)
        if p ~= nil then
            players[name] = p
            if p.Is_Human() and p.Get_Tech_Level() > top then
                top = p.Get_Tech_Level()
            end
        end
    end
    for name, p in pairs(players) do
        if (not p.Is_Human()) and p.Get_Tech_Level() < top then
            Story_Event("EAWR_TECH_" .. name .. "_" .. top)
        end
    end
end
