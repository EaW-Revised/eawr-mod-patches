-- Author MWY --
require("pgevents")

function Definitions()
	MinContrastScale = 1.0
	MaxContrastScale = 1.5
	PerFailureContrastAdjust = 0.15

	Category = "GC_Conquer_Enemy_Planet"
	TaskForce = {
		{
			"SpaceForce",
			"MinimumTotalSize = 3",
			-- Empire Heroes
			"Vader_GC_Company_Predator | Vader_GC_Company_Devastator = 0, 1",
			-- Empire Ships
			"Arc-170_Squadron_E = 0, 10",
			"Broadside_Cruiser | Broadside_Cruiser_Warlords | Broadside_Cruiser_DB = 0, 5",
			"Lancer = 0, 10",
			"Vigil_Corvette = 0, 10",
			"Imperial_Escort_Carrier = 0, 10",
			"MissileBoat_Squadron = 0, 10",
			"MTC_Repair | MTC_Repair_Warlords = 0, 2",
			"Skipray_Squadron_E = 0, 10",
			"Allegiance_Star_Destroyer | Allegiance_Star_Destroyer_Warlords = 0, 5",
			"Puifier_Super_Star_Destroyer | Annihilator_Super_Star_Destroyer = 0, 1",
			"Dominator_Star_Destroyer = 0, 3",
			"Enforcer_Cruiser = 0, 15",
			"Gladiator_Star_Destroyer | Gladiator_Star_Destroyer_R | Gladiator_Star_Destroyer_U | Gladiator_Star_Destroyer_Rep | Gladiator_Star_Destroyer_Warlords | Gladiator_Star_Destroyer_Loadout2 = 0, 10",
			"Immobilizer_Cruiser | Immobilizer_Cruiser_R | Immobilizer_Cruiser_Republic | Immobilizer_Cruiser_U = 0, 3",
			"Star_Destroyer | Star_Destroyer_Rep | Star_Destroyer_Warlords = 0, 10",
			"Star_Destroyer_Ion | Star_Destroyer_Ion_Warlords = 0, 5",
			"Star_Destroyer_II | Star_Destroyer_II_Warlords | Star_Destroyer_II_Rep = 0, 10",
			"Procursator | Procursator_Warlords | Procursator_AI = 0, 10",
			"Procursator_Ion | Procursator_Ion_Warlords = 0, 5",
			"Tector_Star_Destroyer_Imperial = 0, 10",
			"Titan_Star_Destroyer = 0, 2",
			"Victory_Destroyer | Victory_Destroyer_R | Victory_Destroyer_U | Victory_Destroyer_CSA | Victory_Destroyer_Rep = 0, 10",
			"Vindicator_Cruiser | Vindicator_Cruiser_Warlords = 0, 20",
			"Xyston_Star_Destroyer = 0, 5",
			"Tartan_Patrol_Cruiser = 0, 10",
			"TIE_Avenger_Squadron = 0, 10",
			"TIE_Defender_Squadron | TIE_Defender_Squadron_Warlords | TIE_Defender_Elite_Squadron = 0, 10",
			"TIE_Hunter_Squadron = 0, 10",
			"TIE_Interceptor_Royal_Squadron = 0, 3",
			"TIE_Phantom_Squadron = 0, 5",
			"TIE_Scimitar_Squadron = 0, 10",
			"Ton_Falk_Carrier | Ton_Falk_Carrier_Loadout2 | Ton_Falk_Carrier_Loadout3 | Ton_Falk_Carrier_Warlords = 0, 10",
			"Torpedo_Sphere = 0, 2",
			"Venator_Empire = 0, 10",
			"XG1_Starwing_Squadron = 0, 10",
			-- CEC Ships
			"XX_777_Droid_Frigate_R | XX_777_Droid_Frigate_E | XX_777_Droid_Frigate_U | XX_777_Droid_Frigate_Rep | XX_777_Droid_Frigate_CIS = 0, 10",
			"YT_Squadron_R | YT_Squadron_E | YT_Squadron_U | YT_Squadron_CIS | YT_Squadron_Republic = 0, 5",
			-- CIS Ships
			"Allocator_Destroyer_CIS = 0, 5",
			"Belbullab_22_Squadron_CIS = 0, 10",
			"Belbullab_24_Squadron_CIS = 0, 10",
			"C9979_Carrier_CIS = 0, 10",
			"Trident_Corvette_CIS = 0, 5",
			"Fantail_Destroyer_CIS = 0, 10",
			"Geonosian_Cruiser_U | Geonosian_Cruiser_CIS = 0, 10",
			"Hardcell_Battle_Refit_CIS = 0, 10",
			"Lucrehulk_CIS = 0, 3",
			"Lucrehulk_Battleship_CIS = 0, 3",
			"Munificent_Frigate_U | Munificent_Frigate_CIS_Kalani = 0, 5",
			"Munificent_Frigate_CIS = 0, 20",
			"Captor_HMC_CIS = 0, 8",
			"Commerce_Guild_Light_Cruiser_CIS = 0, 15",
			"Rogue_Class_Squadron_CIS = 0, 10",
			"Providence_Destroyer_R | Providence_Destroyer_U = 0, 3",
			"Providence_Destroyer_CIS = 0, 10",
			"Recusant_Destroyer_U | Recusant_Destroyer_CIS = 0, 10",
			"Recusant_Light_Destroyer_U | Recusant_Light_Destroyer_CIS = 0, 10",
			"Subjugator_U | Subjugator_CIS = 0, 1",
			"DH-OMNI_Supplyship_CIS = 0, 3",
			"TDF_Heavy_Bomber_Squadron_CIS = 0, 10",
			"LOSS_Fighter_Squadron_CIS = 0, 10",
			--Misc Ships
			"IPV1_System_Patrol_Craft_Warlords | IPV1_System_Patrol_Craft_HC = 0, 5",
			"Invincible_E | Invincible_R | Invincible_U = 0, 3",
			"Invincible_Rep | Invincible_CSA = 0, 10",
			"Empire_Fleet_Commander_Captain | Rebel_Fleet_Commander_Captain | Republic_Fleet_Commander_Captain | CIS_Fleet_Commander_Captain = 0, 2",
			"Empire_Fleet_Commander_Admiral | Rebel_Fleet_Commander_Admiral | Endurance_Combat_Carrier | Republic_Fleet_Commander_Admiral | CIS_Fleet_Commander_Admiral = 0, 2",
			--Hapan Ships
			"Battledragon_R | Battledragon_U | Battledragon_CIS | Battledragon_Republic = 0, 3",
			"Battledragon_H = 0, 15",
			"Miytil_Bomber_Squadron_R | Miytil_Bomber_Squadron_U | Miytil_Bomber_Squadron_Republic | Miytil_Bomber_Squadron_CIS = 0, 3",
			"Miytil_Bomber_Squadron_H = 0, 15",
			"MiyTok_Squadron_R | MiyTok_Squadron_U | MiyTok_Squadron_Republic | MiyTok_Squadron_CIS = 0, 3",
			"MiyTok_Squadron_H = 0, 15",
			"Nova_Cruiser_R | Nova_Cruiser_U | Nova_Cruiser_Republic | Nova_Cruiser_CIS = 0, 3",
			"Nova_Cruiser_H = 0, 20",
			--Mandalorian
			"Basilisk_Squadron_R | Basilisk_Squadron_U | Basilisk_Squadron_Republic | Basilisk_Squadron_CIS = 0, 3",
			"Basilisk_Squadron_Mand = 0, 10",
			"Crusader_Gunship_R | Crusader_Gunship_U | Crusader_Gunship_CIS | Crusader_Gunship_Republic = 0, 3",
			"Crusader_Gunship_Mand = 0, 15",
			"Jehavey_R | Jehavey_U | Jehavey_CIS | Jehavey_Republic = 0, 3",
			"Jehavey_Mand = 0, 15",
			"Kandosii_R | Kandosii_U | Kandosii_Republic | Kandosii_CIS = 0, 3",
			"Kandosii_Mand = 0, 10",
			"Kedalbe_Battleship_R | Kedalbe_Battleship_U | Kedalbe_Battleship_Republic | Kedalbe_Battleship_CIS = 0, 3",
			"Kedalbe_Battleship_Mand = 0, 10",
			"Kyramud_R | Kyramud_U | Kyramud_CIS | Kyramud_Republic = 0, 3",
			"Kyramud_Mand = 0, 10",
			"StarViper_Squadron_R | StarViper_Squadron_Republic | StarViper_Squadron_CIS = 0, 3",
			"StarViper_Squadron_Mand = 0, 10",
			--Naboo
			"N1_Squadron_R | N1_Squadron_Rep = 0, 10",
			--Old Republic and Sith
			"Aurek_Squadron_R | Aurek_Squadron_U | Aurek_Squadron_Republic = 0, 3",
			"Aurek_Squadron_Sith = 0, 10",
			"Centurion_Battlecruiser_E | Centurion_Battlecruiser_U | Centurion_Battlecruiser_Republic = 0, 3",
			"Centurion_Battlecruiser_S = 0, 10",
			"Foray_Corvette_R | Foray_Corvette_U | Foray_Corvette_Republic = 0, 5",
			"Foray_Corvette_S = 0, 10",
			"Hammerhead_Frigate_R | Hammerhead_Frigate_Republic = 0, 5",
			"Hammerhead_Frigate_S = 0, 20",
			"Harrower_E | Harrower_S = 0, 3",
			"Sith_Interdictor_CIS = 0, 3",
			"Sith_Interdictor_S = 0, 15",
			--Republic
			"Acclamator_E | Acclamator_Rep | Acclamator_CSA = 0, 15",
			"Acclamator_R | Acclamator_U = 0, 3",
			"Acclamator_II | Acclamator_II_Warlords | Acclamator_II_Rep = 0, 15",
			"Arc-170_Squadron_Rep = 0, 10",
			"Arquitens_E | Arquitens_Rep | Arquitens_Warlords = 0, 15",
			"Consular_R | Consular_Rep = 0, 10",
			"Carrack_Strike_Cruiser_Rep | Carrack_Strike_Cruiser_E | Carrack_Strike_Cruiser_Warlords = 0, 10",
			"Delta_7_Starfighter_Squadron_NR | Delta_7_Starfighter_Squadron_Republic | Delta_7_Starfighter_Squadron_Republic_Temple | Delta_7_Starfighter_Squadron_Republic_Jedi = 0, 10",
			"Dreadnaught_Cruiser_R | Dreadnaught_Cruiser_Rep | Dreadnaught_Cruiser_CSA | Dreadnaught_Cruiser_Warlords = 0, 10",
			"Gozanti_Squadron_E | Gozanti_Squadron_U | Gozanti_Squadron_CSA | Gozanti_Squadron_Rep | Gozanti_Squadron_Warlords |Gozanti_Squadron_CIS = 0, 10",
			"Mandator_II_E | Mandator_II_R | Mandator_II_U | Mandator_II_Republic = 0, 1",
			"Pelta_Rep = 0, 5",
			"Pelta_Refit_Republic = 0, 3",
			"Pelta_Refit_R = 0, 10",
			"Praetor_Battlecruiser_E | Praetor_Battlecruiser_R | Praetor_Battlecruiser_U | Praetor_Battlecruiser_Republic = 0, 1",
			"Secutor_Rep = 0, 5",
			"Secutor_Empire = 0, 3",
			"Servator | Servator_CW = 0, 5",
			"VictoryII_Star_Destroyer_E | VictoryII_Star_Destroyer_Warlords | VictoryII_Star_Destroyer_Rep = 0, 10",
			"Tector_Star_Destroyer_Republic = 0, 10",
			"V-19_Squadron_Rep = 0, 5",
			"Valiant_Rep = 0, 5",
			"Venator_Rep | Venator_Warlords = 0, 10",
			"VictoryII_Frigate_E | VictoryII_Frigate_Warlords | VictoryII_Frigate_Rep = 0, 10",
			"V-Wing_Squadron_Republic = 0, 5",
			"BTL-B_Y-Wing_Squadron = 0, 5",
			"Z-95_Squadron_U | Z-95_Squadron_Rep | Z-95_Squadron_CSA = 0, 10",
			"Hullcracker_Squadron_Rep | Hullcracker_Squadron_CSA = 0, 10",
			"J45_Sabre_Squadron_Rep = 0, 10",
			"R32_Interceptor_Squadron_Rep = 0, 10",
			--Rebels
			"Arc-170_Squadron_R = 0, 10",
			"Assault_Frigate_Mark_II = 0, 10",
			"U571_CHG_R = 0, 10",
			"Bothan_Assault_Cruiser_R | Bothan_Assault_Cruiser_Republic = 0, 10",
			"Corellian_Destroyer | Corellian_Destroyer_Rep = 0, 10",
			"CR-90_Corvette_CSA | CR-90_Corvette_Rep | CR-90_Corvette_Warlords = 0, 5",
			"CR-90_Corvette = 0, 10",
			"DP-20_Corvette_CSA | DP-20_Corvette_Rep | DP-20_Corvette_HC = 0, 5",
			"DP-20_Corvette = 0, 10",
			"GR75_Tender_R = 0, 10",
			"Marauder_Missile_Cruiser | Marauder_Missile_Cruiser_CSA = 0, 10",
			"Cutlass_Squadron | Cutlass_Squadron_U |Cutlass_Squadron_CIS = 0, 10",
			"Dauntless_Cruiser_U | Dauntless_Cruiser_Republic | Dauntless_Cruiser_CIS = 0, 2",
			"Dauntless_Cruiser_R = 0, 5",
			"Endurance_Fleet_Carrier = 0, 5",
			"Liberator_Carrier_R | Liberator_Carrier_Loadout2 | Liberator_Carrier_Loadout3 | Liberator_Carrier_Loadout4 = 0, 5",
			"Liberator_Carrier_U | Liberator_Carrier_U2 | Liberator_Carrier_U3 = 0, 2",
			"MC-30_Frigate = 0, 15",
			"MC-50_Frigate | MC-50_Frigate_AI = 0, 15",
			"MC-80_Star_Cruiser = 0, 10",
			"MC-80_Wingless_Cruiser | MC80_Wingless_Cruiser_AI = 0, 5",
			"Nebula_Star_Destroyer = 0, 10",
			"Nebulon_B_Frigate | Nebulon_B_Frigate_CSA | Nebulon_B_Frigate_Warlords = 0, 10",
			"PT-1_Squadron | PT-1_Squadron_Naboo_Republic = 0, 5",
			"Quasar_Carrier_R | Quasar_Carrier_Loadout2 | Quasar_Carrier_Loadout3 | Quasar_Carrier_Loadout4 = 0, 10",
			"Quasar_Carrier_E | Quasar_Carrier_U | Quasar_Carrier_CIS | Quasar_Carrier_Republic = 0, 5",
			"A-Wing_Squadron | A-Wing_Elite_Squadron = 0, 10",
			"B-Wing_Squadron | B-Wing_TL_Squadron | B-Wing_Elite_Squadron = 0, 10",
			"E-Wing_Squadron = 0, 10",
			"K-Wing_Squadron = 0, 5",
			"T-Wing_Squadron = 0, 10",
			"U-Wing_Squadron = 0, 5",
			"X-Wing_Squadron_E | X-Wing_Squadron_Warlords = 0, 3",
			"X-Wing_Squadron = 0, 15",
			"Y-Wing_Squadron = 0, 15",
			"Y-Wing_Squadron_Rep = 0, 5",
			"X4_Squadron = 0, 10",
			"XB-17_Squadron | XB-17_Squadron_Rep = 0, 10",
			"Z-95_Squadron_R = 0, 10",
			"Hullcracker_Squadron_R = 0, 10",
			--Criminal Underworld
			"Arc-170_Squadron_U = 0, 10",
			"Interceptor_IV | Interceptor_V | Interceptor_V_HC = 0, 10",
			"Javelin_U = 0, 10",
			"Privateer_Battleship | Privateer_Battleship_HC = 0, 5",
			"Rihkxyrk_Squadron = 0, 10",
			"Sabaoth_Destroyer | Sabaoth_Destroyer_CIS = 0, 5",
			"Skipray_Squadron | Skipray_Squadron_CSA = 0, 10",
			"Supa_Fighter_Squadron = 0, 10",
			"Trireme_Gunship | Trireme_Gunship_CIS = 0, 10"
			,"Warlord_Corvette = 0, 10"
			,"T2_Ugly_Fighter_Squadron = 0, 10"
			,"T2_Ugly_Bomber_Squadron = 0, 10"
			,"T3_Ugly_Fighter_Squadron = 0, 10"
			,"T3_Ugly_Bomber_Squadron = 0, 10",
			--Hutt Ships
			"Hutt_Capital | Hutt_Capital_HC = 0, 8",
			"Corona_Corvette = 0, 1",
			"Marauder_Missile_Cruiser_U | Marauder_Missile_Cruiser_HC = 0, 15",
			"Minstrel_Corvette_HC = 0, 10",
			"Warlord_Corvette_HC = 0, 15",
			"Hutt_Destroyer | Hutt_Destroyer_HC = 0, 10",
			"Krayt_Gunship_Squadron | Krayt_Gunship_Squadron_HC | Krayt_Gunship_Squadron_Mand = 0, 10",
			"Hutt_Medium_Frigate | Hutt_Medium_Frigate_HC = 0, 10",
			"Hutt_MRCruiser_U | Hutt_MRCruiser_HC = 0, 10",
			"Hutt_Solar_Sailer_Frigate | Hutt_Solar_Sailer_Frigate_HC = 0, 5",
			"Turbo_Sailer_Squadron | Turbo_Sailer_Squadron_HC | Turbo_Sailer_Elite_Squadron = 0, 10",
			--Zann Ships
			"StarViper_Squadron_U = 0, 10",
			"Venator_Underworld | Venator_Underworld_Loadout2 = 0, 10",
			"Hullcracker_Squadron_U = 0, 10",
			"Arc-175_Squadron = 0, 10",
			"Hammerhead_Frigate_Underworld = 0, 15",
			"Krayt_Class_Destroyer = 0, 5",
			"Hammerhead_B_Frigate = 0, 15",
			"Recusant_Destroyer_II = 0, 10",
			"Vengeance_Frigate | Ordnance_Frigate = 0, 10",
			--Disabled
			"-MTC_Spy",
			"-MTC_Spy_R",
			"-MTC_Spy_U",
			"-MTC_Spy_Republic",
			"-MTC_Spy_CIS",
			"-MTC_Spy_Warlords",
			"-MTC_Repair_R",
			"-MTC_Repair_Republic",
			"-MTC_Repair_U",
			"-MTC_Repair_CIS",
			"-Procursator_R",
			"-Procursator_U",
			"-Star_Destroyer_R",
			"-Star_Destroyer_U",
			"-Star_Destroyer_II_R",
			"-Star_Destroyer_II_U",
			"-Eclipse_Star_Dreadnought",
			"-Executor_Star_Dreadnought",
			"-Viscount_Star_Defender",
			"-Subjugator_Zann",
			"-Captor_HMC_Strategic_Garrison_CIS",
			--Disabled CIS Crossbuildables
			"-XX_777_Droid_Frigate_R",
			"-XX_777_Droid_Frigate_E",
			"-Porax_38_Squadron_R",
			"-Porax_38_Squadron_E",	
			"-Porax_38_Squadron_Republic",	
			"-Trident_Corvette_E",
			"-Trident_Corvette_R",	
			"-Trident_Corvette_U",	
			"-Geonosian_Cruiser_E",
			"-Geonosian_Cruiser_R",
			"-Munificent_Frigate_R",
			"-Munificent_Frigate_E",
			"-Commerce_Guild_Light_Cruiser_R",
			"-Commerce_Guild_Light_Cruiser_E",
			"-Commerce_Guild_Light_Cruiser_U",
			"-DH-OMNI_Supplyship_R",
			"-DH-OMNI_Supplyship_E",
			"-DH-OMNI_Supplyship_U",
			"-C9979_Carrier_R",
			"-C9979_Carrier_E",
			"-C9979_Carrier_U",
			"-Fantail_Destroyer_R",
			"-Fantail_Destroyer_E",
			"-Fantail_Destroyer_U",
			"-Recusant_Destroyer_R",
			"-Recusant_Destroyer_E",
			"-Recusant_Light_Destroyer_R",
			"-Recusant_Light_Destroyer_E",
			"-Providence_Destroyer_E",
			"-Lucrehulk_R",
			"-Lucrehulk_E",
			"-Lucrehulk_Battleship_R",
			"-Lucrehulk_Battleship_E",
			"-Subjugator_R",
			"-Subjugator_E",
			--Disabled Republic Crossbuildables
			"-Venator_R",
			"-Venator_E",
			"-Venator_U",
			"-Secutor_E",
			"-Secutor_R",
			"-Secutor_U",
			"-Arquitens_R",
			"-Arquitens_U",
			"-N1_Squadron_E",
			"-N1_Squadron_U",
			"-Consular_E",
			"-Consular_U",
			"-Dreadnaught_Cruiser_E",
			"-Dreadnaught_Cruiser_U",
			"-Dreadnaught_Cruiser_CIS",
			"-VictoryII_Star_Destroyer_R",
			"-VictoryII_Star_Destroyer_U",
			"-VictoryII_Frigate_R",
			"-VictoryII_Frigate_U",
			"-Carrack_Strike_Cruiser_R",
			"-Carrack_Strike_Cruiser_U",
			"-Z-95_Squadron_E",
			"-Hullcracker_Squadron_E",	
			--Disabled Old Republic Crossbuildables
			"-Aurek_Squadron_E",
			"-Aurek_Squadron_CIS",
			"-Centurion_Battlecruiser_CIS",
			"-Centurion_Battlecruiser_R",
			"-Foray_Corvette_E",
			"-Foray_Corvette_CIS",
			"-Hammerhead_Frigate_E",
			"-Hammerhead_Frigate_U",
			"-Harrower_R",
			"-Harrower_U",
			"-Harrower_Republic",
			"-Harrower_CIS",
			"-Sith_Interdictor",
			"-Sith_Interdictor_Republic",
			--Disabled Imperial
			"-Immobilizer_Cruiser_CIS",
			"-Vindicator_Cruiser_R",
			"-Vindicator_Cruiser_U",
			"-Ton_Falk_Carrier_R",
			"-Ton_Falk_Carrier_U",
			--Disabled Hapan
			"-MiyTok_Squadron_E",
			"-Nova_Cruiser_E",
			"-Battledragon_E",
			--Disabled Rebel crossbuildables
			"-Bothan_Assault_Cruiser_E",
			"-Bothan_Assault_Cruiser_U",
			"-Bothan_Assault_Cruiser_CIS",
			"-Dauntless_Cruiser_E",
			"-Liberator_Carrier_E",
			"-Liberator_Carrier_E2",
			"-PT-1_Squadron_Naboo_E",
			"-PT-1_Squadron_Naboo_U",
			"-PT-1_Squadron_Naboo_CIS",
			--Disabled Mando
			"-Basilisk_Squadron_E",
			"-Crusader_Gunship_E",
			"-Jehavey_E",
			"-Kandosii_E",
			"-Kedalbe_Battleship_E",
			"-Kyramud_R",
			"-StarViper_Squadron_E",
			"-Krayt_Gunship_Squadron_E",
			"-Krayt_Gunship_Squadron_R",
			--Disabled because currently useless, should be fixed
			"-Ton_Falk_Carrier_Loadout4",
		},
		{
			"GroundForce",
			"MinimumTotalSize = 2",
			"Regiment = 2,10",
			"Vader_GC_Company_Predator | Vader_GC_Company_Devastator = 0, 1"
		}
	}

	TimeOfForceRemainingOnPlanetAfterConquest = 10.0
	MaxUnitsOnGround = 3.0
	ForceStates = {
		NONE = 0,
		NEEDSBUILDUP = 1,
		BUILTUP = 2,
		BUILDUPFAILED = 3,
		READY = 4,
		TERRITORYSECURED = 5,
		DESTROYED = 6,
		DONE = 7
	}
	SpaceForceState = ForceStates.NONE
	GroundForceState = ForceStates.NONE
	PlanetName = ""
end

function SpaceForce_Thread()
	PlanId = GameRandom.Get_Float()
	-- Since we're using plan failure to adjust contrast, we're
	-- only concerned with failures in battle. Default the
	-- plan to successful and then
	-- only on the event of our task force being killed is the
	-- plan set to a failed state.
	SpaceForce.Set_As_Goal_System_Removable(false)

	PlanetName = Target.Get_Type().Get_Name()
	local playerName = PlayerObject.Get_Faction_Name()
	-- if playerName == "UNDERWORLD" or playerName == "REBEL" or playerName == "EMPIRE" then
	-- 	Add_Planet_Highlight(Target, PlanetName)
	-- end
	DebugMessage("Plan %s: invading planet: %s", PlanId, PlanetName)

	SpaceForce.Set_Plan_Result(true)

	if SpaceForce.Are_All_Units_On_Free_Store() then
		SpaceForceState = ForceStates.READY
	else
		SpaceForceState = ForceStates.NEEDSBUILDUP
	end
	DebugMessage("Plan %s: SpaceForceState: %s", PlanId, SpaceForceState)

	AwaitBothThreadsToInit()

	if GroundForceState == ForceStates.NEEDSBUILDUP or SpaceForceState == ForceStates.NEEDSBUILDUP then
		if SpaceForceState == ForceStates.NEEDSBUILDUP then
			DebugMessage("Plan %s: Assembling SpaceForce", PlanId)
			BuildForce(SpaceForce)

			DebugMessage("Plan %s: SpaceForce Assembled", PlanId)
			SpaceForceState = ForceStates.BUILTUP
		end

		DebugMessage("Plan %s: SpaceForce Awaiting Ground Production.", PlanId)
		AwaitPossibleForceProduction()
		Release_Forces_And_Exit()
	elseif GroundForceState == ForceStates.READY and SpaceForceState == ForceStates.READY then
		BuildForce(SpaceForce, true)
		
		BlockOnCommand(SpaceForce.Move_To(Target), 120)
		
		local attackSuccess = (EvaluatePerception("Planet_Has_Friendly_Space_Force_In_Orbit", PlayerObject, Target) > 0)
		if not attackSuccess or SpaceForce.Get_Force_Count() == 0 then
			SpaceForceState = ForceStates.DESTROYED
			SpaceForce.Set_Plan_Result(false)
			DebugMessage("Plan %s: SpaceForce lost battle.", PlanId)
			Release_Forces_And_Exit()
		else
			SpaceForceState = ForceStates.TERRITORYSECURED

			DebugMessage("Plan %s: SpaceForce successfull.", PlanId)

			AwaitForceStates(nil, {ForceStates.TERRITORYSECURED, ForceStates.DESTROYED, ForceStates.DONE})

			if GroundForceState == ForceStates.TERRITORYSECURED then
				SleepOnSuccess()
			end
		end
	end

	Release_Forces_And_Exit()
end

function GroundForce_Thread()
	-- Needs to be done by both taskforces - sometimes we may only create a ground force, and if we
	-- declare it a failure we'll just end up with crazy contrast escalation.
	GroundForce.Set_As_Goal_System_Removable(false)
	GroundForce.Set_Plan_Result(true)

	if GroundForce.Are_All_Units_On_Free_Store() then
		GroundForceState = ForceStates.READY
	else
		GroundForceState = ForceStates.NEEDSBUILDUP
	end
	DebugMessage("Plan %s: GroundForceState: %s", PlanId, GroundForceState)

	AwaitBothThreadsToInit()

	if GroundForceState == ForceStates.NEEDSBUILDUP or SpaceForceState == ForceStates.NEEDSBUILDUP then
		if GroundForceState == ForceStates.NEEDSBUILDUP then
			DebugMessage("Plan %s: Assembling GroundForce", PlanId)
			BuildForce(GroundForce)

			DebugMessage("Plan %s: GroundForce Assembled", PlanId)
			GroundForceState = ForceStates.BUILTUP
		end

		DebugMessage("Plan %s: GroundForce Awaiting Space Production.", PlanId)
		AwaitPossibleForceProduction()
		Release_Forces_And_Exit()
	elseif GroundForceState == ForceStates.READY and SpaceForceState == ForceStates.READY then
		BuildForce(GroundForce, true, true)

		AwaitForceStates({ForceStates.TERRITORYSECURED, ForceStates.DESTROYED, ForceStates.DONE}, nil)

		if SpaceForceState == ForceStates.DESTROYED or GroundForceState == ForceStates.DESTROYED then
			Release_Forces_And_Exit()
		end

		if not LaunchUnits(GroundForce) then
			Release_Forces_And_Exit()
		end

		BlockOnCommand(GroundForce.Move_To(Target), 120)

		local invasionSuccess = Invade(GroundForce)

		if not invasionSuccess then
			GroundForce.Set_Plan_Result(false)
			GroundForceState = ForceStates.DESTROYED
			DebugMessage("Plan %s: GroundForce lost battle.", PlanId)
			Release_Forces_And_Exit()
		else
			GroundForce.Test_Target_Contrast(false)

			LaunchUnits(GroundForce)
			unit_table = GroundForce.Get_Unit_Table()
			counter = 1
			for _, unit in pairs(unit_table) do
				if TestValid(unit) then
					if counter > MaxUnitsOnGround then
						GroundForce.Release_Unit(unit)
					end
					counter = counter + 1
				end
			end
			LandUnits(GroundForce)

			GroundForceState = ForceStates.TERRITORYSECURED
			DebugMessage("Plan %s: GroundForce successfull.", PlanId)

			SleepOnSuccess()
		end
	end
	
	Release_Forces_And_Exit()
end

function AwaitBothThreadsToInit()
	AwaitForceStates({ForceStates.READY, ForceStates.NEEDSBUILDUP, ForceStates.DONE}, {ForceStates.READY, ForceStates.NEEDSBUILDUP, ForceStates.DONE})

	DebugMessage("Plan %s: AwaitBothThreadsToInit Done", PlanId)
end

function AwaitPossibleForceProduction()
	DebugMessage("AwaitPossibleForceProduction: %s", GroundForceState)
	AwaitForceStates({ForceStates.READY, ForceStates.BUILTUP, ForceStates.BUILDUPFAILED, ForceStates.DONE}, {ForceStates.READY, ForceStates.BUILTUP, ForceStates.BUILDUPFAILED, ForceStates.DONE})
end

function AwaitForceStates(spaceForceStatesToAwait, groundForceStatesToAwait)
	local maxTime = 300
	local sleepTime = 0.25
	local currentTime = 0
	local spaceBreak = true
	local groundBreak = true
	local loopId = GameRandom.Get_Float()

	if spaceForceStatesToAwait then
		spaceBreak = false
	end
	if groundForceStatesToAwait then
		groundBreak = false
	end

	while (groundBreak == false or spaceBreak == false) and (currentTime < maxTime) do
		DebugMessage("Plan %s: Awaiting break (%s).", PlanId, loopId)

		if spaceForceStatesToAwait ~= nil then
			for _, spaceState in pairs(spaceForceStatesToAwait) do
				if not spaceBreak and SpaceForceState == spaceState then
					DebugMessage("Break on SpaceForceState: %s", SpaceForceState)
					spaceBreak = true
				end
			end
		end

		if groundForceStatesToAwait ~= nil then
			for _, groundState in pairs(groundForceStatesToAwait) do
				if not groundBreak and GroundForceState == groundState then
					DebugMessage("Break on GroundForceState: %s", GroundForceState)
					groundBreak = true
				end
			end
		end

		Sleep(sleepTime)
		currentTime = currentTime + sleepTime
	end

	DebugMessage("Plan %s: Await Ended (%s). spacebreak: %s, groundBreak: %s, loop-time: %s", PlanId, loopId, tostring(spaceBreak), tostring(groundBreak), currentTime)
end

function SleepOnSuccess()
	Sleep(TimeOfForceRemainingOnPlanetAfterConquest)
end

function Release_Forces_And_Exit()
	SpaceForceState = ForceStates.DONE
	GroundForceState = ForceStates.DONE
	Release_Ground_And_Space_Forces()
	DebugMessage("Plan %s: Script Exit", PlanId)
	ScriptExit()
end

function Release_Ground_And_Space_Forces()
	-- Remove_Planet_Highlight(PlanetName)

	DebugMessage("Releasing Forces...")
	DebugMessage("Plan %s: Script Exit", PlanId)
	if GroundForce then
		GroundForce.Release_Forces(1.0)
		GroundForce.Set_As_Goal_System_Removable(true)
		DebugMessage("Plan %s: Released GroundForce", PlanId)
	end
	if SpaceForce then
		SpaceForce.Release_Forces(1.0)
		SpaceForce.Set_As_Goal_System_Removable(true)
		DebugMessage("Plan %s: Released SpaceForce", PlanId)
	end
end

function SpaceForce_Production_Failed(tf, failed_object_type)
	DebugMessage("Plan %s: Space Production Failed", PlanId)
	if SpaceForceState == ForceStates.NEEDSBUILDUP then
		SpaceForceState = ForceStates.BUILDUPFAILED
		AwaitForceStates(nil, {ForceStates.READY, ForceStates.BUILTUP, ForceStates.BUILDUPFAILED, ForceStates.TERRITORYSECURED, ForceStates.DONE, ForceStates.DESTROYED})
		Release_Forces_And_Exit()
	end
end

function GroundForce_Production_Failed(tf, failed_object_type)
	DebugMessage("Plan %s: Ground Production Failed", PlanId)
	if GroundForceState == ForceStates.NEEDSBUILDUP then
		GroundForceState = ForceStates.BUILDUPFAILED
		AwaitForceStates({ForceStates.READY, ForceStates.BUILTUP, ForceStates.BUILDUPFAILED, ForceStates.TERRITORYSECURED, ForceStates.DONE, ForceStates.DESTROYED}, nil)
		Release_Forces_And_Exit()
	end
end

function SpaceForce_Original_Target_Owner_Changed(tf, old_owner, new_owner)
	--ThatOneBullet: Do nothing here
end

function GroundForce_Original_Target_Owner_Changed(tf, old_owner, new_owner)
	--ThatOneBullet: Do nothing here
end

function SpaceForce_No_Units_Remaining()
	DebugMessage("Plan %s: SpaceForce has not units remaining.", PlanId)
	if not (SpaceForceState == ForceStates.DONE) then
		DebugMessage("SpaceForce No Units Left")
		SpaceForce.Set_Plan_Result(false)
		SpaceForceState = ForceStates.DESTROYED
		AwaitForceStates(nil, {ForceStates.READY, ForceStates.BUILTUP, ForceStates.BUILDUPFAILED, ForceStates.TERRITORYSECURED, ForceStates.DONE, ForceStates.DESTROYED})
		Release_Forces_And_Exit()
	end
end

function GroundForce_No_Units_Remaining()
	DebugMessage("Plan %s: GroundForce has not units remaining.", PlanId)
	if not (GroundForceState == ForceStates.DONE) then
		SpaceForce.Set_Plan_Result(false)
		GroundForceState = ForceStates.DESTROYED
		AwaitForceStates({ForceStates.READY, ForceStates.BUILTUP, ForceStates.BUILDUPFAILED, ForceStates.TERRITORYSECURED, ForceStates.DONE, ForceStates.DESTROYED}, nil)
		Release_Forces_And_Exit()
	end
end