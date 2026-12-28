local addonName, EXT = ...

if EXT.State and EXT.State.libraryIncompatible then return end

-- Library
local AWL = ArcaneWizardLibrary
local Addon = AWL:GetAddon(addonName)

-- Module imports
local Options = EXT.Modules.Options
local Tooltip = EXT.Modules.Tooltip
local Utils = EXT.Modules.Utils

-- Variables
local isInitialized = false

--------------
--- Frames ---
--------------

local ExpositumFrame = CreateFrame("Frame", "Expositum")

-----------------------
--- Local Functions ---
-----------------------

local function SlashCommand(msg)
	if not isInitialized then return end

	local command = strtrim(msg or ""):lower()

	if command == "" then
		Utils:OpenSettings()
	elseif command == "changelog" then
		AWL.Frames:OpenChangelog(addonName, EXT.CHANGELOG)
	elseif command == "log" then
		AWL.Frames:OpenDebugHistory(addonName)
	elseif command == "version" then
		Addon:PrintVersion()
	elseif command == "profile" then
		Addon:PrintActiveProfile()
	elseif command == "help" then
		Utils.OpenHelp()
	else
		Addon:PrintSlashHelp(SLASH_Expositum1)
	end
end

------------------------
--- Public Functions ---
------------------------

function ExpositumFrame:OnEvent(event, ...)
	self[event](self, event, ...)
end

function ExpositumFrame:ADDON_LOADED(_, addOnName)
	if addOnName ~= addonName or isInitialized then return end

	local dbInit = Utils:InitializeDatabase()

	if not dbInit then
		Addon:AbortInitialization(self)

		return
	end

	Utils:InitializeMinimapButton()
	Options:Initialize()

	Tooltip:Initialize()

	Addon:OpenSettingsOnLoading()

	isInitialized = true

	Utils:PrintDebugAdvanced(
		"InitializeDatabase: key=%s, createdProfile=%s, createdProfileKey=%s, cleanedOptions=%s, activeProfile=%s",
		dbInit.characterGUID,
		dbInit.createdProfile,
		dbInit.createdProfileKey,
		dbInit.cleanedOptions,
		dbInit.activeProfile
	)
	Utils:PrintDebug("Addon fully loaded.")
end

ExpositumFrame:RegisterEvent("ADDON_LOADED")
ExpositumFrame:SetScript("OnEvent", ExpositumFrame.OnEvent)

SLASH_Expositum1, SLASH_Expositum2 = "/ext", "/expositum"

SlashCmdList["Expositum"] = SlashCommand
