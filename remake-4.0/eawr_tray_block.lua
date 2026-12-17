
-- ------------------------------------------------------------------------------------------------------------------
-- EAWR build-tray filter (EawrTray, docs/ui/tray-lua-api.md), appended to this unit filter script. Everything above
-- this line is the mod's own script, unchanged. The filter is a view of ONE player's screen: a click hides the other
-- categories from that seat's build tray and nothing else. No unit is locked or unlocked for the filter, the game is
-- never paused or unpaused for it, and a co-op partner on the same faction keeps their own filter. The mod's locks for
-- its own purposes (units unavailable until a story event, heroes, Kuat) are untouched. Where EawrTray does not exist
-- (the original game, other engines) nothing below runs and the script behaves as before.
if EawrTray then
    Eawr_Tray_Buttons = {
        b_filters_station = "SpaceBuildings",
        b_filters_capital = "SpaceCapitals",
        b_filters_frigate = "SpaceFrigates",
        b_filters_corvette = "SpaceCorvettesFighters",
    }
    Eawr_Tray_Order = { "b_filters_station", "b_filters_capital", "b_filters_frigate", "b_filters_corvette" }
    Eawr_Tray_Chosen = {} -- the filter each seat chose; saved with the script

    -- The mod's pause dance (a forced press of the pause button so that its lock events could run) is not needed.
    function Toggle_Pause(message) end
    function PauseCheck() end
    function Unpause(message) end
    function Unpause_SpaceTab(message) end
    function Unpause_GroundTab(message) end
    function Flush(message) end

    -- The filter plot still raises the click flags of the filter and tab buttons and the script's loop still answers
    -- them. These helpers are used by the filter steps only, so with empty lists those steps lock and unlock nothing
    -- (the engine's Check_Story_Flag is left alone). The mod's own unlock flags keep working.
    function GetBuildableWithoutCategory(unit_table, category) return {} end
    function GetAllUnitsSpace(unit_table, names) return {} end
    function GetAllUnitsGround(unit_table, names) return {} end

    -- The Remake patch's Empire script asks this before it unlocks Piett. A filter is now only a view of one screen, so
    -- it must never hold back an unlock for the whole side.
    function EAWR_Piett_Visible_Under_Filter() return true end

    function Eawr_Tray_Show(show_player, seat)
        local chosen = Eawr_Tray_Chosen[seat]
        local keep, listed = {}, {}
        local space = {}
        for _, category in pairs(Eawr_Tray_Buttons) do space[category] = true end
        for _, unit in pairs(_GUnitList or {}) do
            if space[unit.Category] then
                listed[unit.UnitName] = true
                if not chosen or chosen == unit.Category then keep[unit.UnitName] = true end
            end
        end
        local hide = {}
        for name in pairs(listed) do
            if not keep[name] then table.insert(hide, name) end
        end
        table.sort(hide)
        EawrTray.Hide_Types(show_player, hide, seat)
        for _, button in ipairs(Eawr_Tray_Order) do
            EawrTray.Set_Selected(show_player, button, chosen == Eawr_Tray_Buttons[button], seat)
        end
    end

    function EawrTray_On_Click(component, click_player, seat)
        local name = string.lower(component)
        local category = Eawr_Tray_Buttons[name]
        if name == "b_space_tab" then
            Eawr_Tray_Chosen[seat] = nil -- as the mod: the tab click clears the filter
        elseif category then
            if Eawr_Tray_Chosen[seat] == category then
                Eawr_Tray_Chosen[seat] = nil
            else
                Eawr_Tray_Chosen[seat] = category
            end
        else
            return
        end
        Eawr_Tray_Show(click_player, seat)
    end

    function EawrTray_On_Refresh(refresh_player, seat) Eawr_Tray_Show(refresh_player, seat) end
end
